LOCAL_PATH := device/yuxin/k01
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
PRODUCT_AAPT_CONFIG := normal mdpi
PRODUCT_AAPT_PREF_CONFIG := mdpi
PRODUCT_CHARACTERISTICS := tablet
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/fstab.first_stage:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt6735 \
    $(LOCAL_PATH)/fstab.mt6735:root/fstab.mt6735 \
    $(LOCAL_PATH)/init.mt6735.rc:root/init.mt6735.rc \
    $(LOCAL_PATH)/ueventd.mt6735.rc:$(TARGET_COPY_OUT_VENDOR)/ueventd.rc \
    frameworks/native/data/etc/android.hardware.touchscreen.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.xml
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=140 \
    ro.hardware.egl=swiftshader \
    ro.opengles.version=196608 \
    ro.config.low_ram=true
PRODUCT_PACKAGES += \
    gralloc.mt6735 \
    libEGL_swiftshader libGLESv1_CM_swiftshader libGLESv2_swiftshader \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    android.hardware.power@1.0-impl \
    android.hardware.power@1.0-service \
    android.hardware.audio@6.0-impl android.hardware.audio.effect@6.0-impl android.hardware.audio.service \
    audio.primary.mt6735 audio.r_submix.default

$(call inherit-product, hardware/yuxin/k01/hardware.mk)
$(call inherit-product, vendor/yuxin/k01/yuxin_k01-vendor.mk)

# Use synchronous FunctionFS on the legacy MediaTek USB gadget.
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.adb.nonblocking_ffs=false \
    sys.usb.ffs.aio_compat=true

# Bound persistent diagnostics to three 1 MiB files on engineering builds.
ifeq ($(TARGET_BUILD_VARIANT),eng)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.logd.logpersistd=logcatd \
    logd.logpersistd.rotate_kbytes=1024 \
    logd.logpersistd.size=3
endif

# Start WifiService before Lineage profiles register their network triggers.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml

# Use AOSP software services until the original secure HALs are supported.
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.0-service \
    android.hardware.gatekeeper@1.0-service.software

# All K01 variants use SwiftShader, including system_server rendering.
PRODUCT_REQUIRES_INSECURE_EXECMEM_FOR_SWIFTSHADER := true

# Trebuchet requests AppWidgetManager when loading the workspace.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.app_widgets.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.app_widgets.xml

# Keep the tablet layout while exposing the K01 cellular radio.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.gsm.xml

# The stock MRA58K image enables two logical SIM slots on one MD1 modem.
SIM_COUNT := 2
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.sim.count=$(SIM_COUNT) \
    ro.telephony.default_network=9,1 \
    ro.mtk_sim_hot_swap=1 \
    persist.radio.multisim.config=dsds \
    ro.mtk_enable_md1=1 \
    ro.mtk_lte_support=1

# The Android 11 policy engine loads legacy stream curves via XInclude.
K01_AUDIO_POLICY := frameworks/av/services/audiopolicy/config
PRODUCT_COPY_FILES += \
    $(K01_AUDIO_POLICY)/audio_policy_configuration_generic.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(LOCAL_PATH)/k01_primary_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/primary_audio_policy_configuration.xml \
    $(foreach name,r_submix_audio_policy_configuration audio_policy_volumes default_volume_tables surround_sound_configuration_5_0,\
        $(K01_AUDIO_POLICY)/$(name).xml:$(TARGET_COPY_OUT_VENDOR)/etc/$(name).xml)

# Register the platform software decoders, including Vorbis for system sounds.
K01_CODECS := frameworks/av/media/libstagefright/data
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    $(K01_CODECS)/media_codecs_google_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_audio.xml \
    $(K01_CODECS)/media_codecs_google_video_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_video_le.xml

PRODUCT_PACKAGES += android.hardware.wifi@1.0-service wpa_supplicant libwpa_client
PRODUCT_PROPERTY_OVERRIDES += wifi.interface=wlan0
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/wpa_supplicant.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant.conf

# The stock STP controller uses a 32-bit Bluetooth HAL.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.bluetooth.factory_bdaddr_file=/nvdata/APCFG/APRDEB/BT_Addr \
    ro.vendor.bt.init=Ready

# Start UsbService for the Connected Devices settings dashboard.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml

# MT6737M uses one modem with two legacy RIL sockets.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/zz-k01-radio.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/zz-k01-radio.rc
PRODUCT_PROPERTY_OVERRIDES += \
    ril.current.share_modem=2 \
    ril.first.md=1 \
    ril.external.md=0 \
    ril.telephony.mode=0

# The DSDS modem exposes LTE on SIM 1 only. Keep carrier provisioning intact.
PRODUCT_PACKAGES += K01PhhIms K01PhhImsOverlay K01VolteOverlay K01CarrierConfigOverlay
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.ims.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.telephony.ims.xml \
    $(LOCAL_PATH)/PhhIms/privapp-permissions-phhims.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-phhims.xml
PRODUCT_PACKAGES += K01SystemUIOverlay
