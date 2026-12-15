$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony.mk)
$(call inherit-product, vendor/lineage/config/common_mini_phone.mk)
$(call inherit-product, device/yuxin/k01/device.mk)

PRODUCT_NAME := lineage_k01
PRODUCT_DEVICE := k01
PRODUCT_BRAND := YUXIN
PRODUCT_MODEL := YUXIN K01
PRODUCT_MANUFACTURER := alps
PRODUCT_LOCALES := zh_CN en_US
TARGET_SCREEN_WIDTH := 240
TARGET_SCREEN_HEIGHT := 320
TARGET_BOOTANIMATION_NAME := 480
PRODUCT_RESTRICT_VENDOR_FILES := false
