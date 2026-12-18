# YUXIN K01 for LineageOS 18.1

Initial engineering target for the MT6737M translator. The display is 240×320. Internal eMMC uses a 16 MiB boot image, a 16 MiB recovery and a 1536 MiB system partition containing vendor. Check out this tree at device/yuxin/k01 and the repositories in lineage.dependencies at their specified paths.

Build xiexgxgxgxg/android_kernel_yuxin_k01 on lineage-18.1 using build-k01-lineage.sh and GCC 4.9. From the LineageOS source root run

    git -C system/libhidl apply "$PWD/device/yuxin/k01/patches/libhidl-k01.patch"
    git -C hardware/interfaces apply "$PWD/device/yuxin/k01/patches/bluetooth-address.patch"
    git -C system/bt apply "$PWD/device/yuxin/k01/patches/bt-k01-feature-pages.patch"
    git -C packages/providers/ContactsProvider apply "$PWD/device/yuxin/k01/patches/contacts-calllog.patch"
    git -C packages/apps/Bluetooth apply "$PWD/device/yuxin/k01/patches/bluetooth-opp.patch"
    git -C packages/apps/LineageParts apply "$PWD/device/yuxin/k01/patches/lineageparts-navbar.patch"
    git -C packages/apps/Settings apply "$PWD/device/yuxin/k01/patches/settings-dumpstate.patch"
    git -C packages/apps/Settings apply "$PWD/device/yuxin/k01/patches/settings-usb-roles.patch"
    git -C packages/apps/Settings apply "$PWD/device/yuxin/k01/patches/settings-developer-rendering.patch"
    git -C packages/apps/Settings apply "$PWD/device/yuxin/k01/patches/settings-home.patch"
    git -C frameworks/libs/systemui apply "$PWD/device/yuxin/k01/patches/iconloader-canvas.patch"
    git -C packages/apps/Trebuchet apply "$PWD/device/yuxin/k01/patches/trebuchet-canvas.patch"
    git -C packages/apps/Trebuchet apply "$PWD/device/yuxin/k01/patches/trebuchet-launch.patch"
    git -C packages/apps/Trebuchet apply "$PWD/device/yuxin/k01/patches/trebuchet-return.patch"
    git -C frameworks/base apply "$PWD/device/yuxin/k01/patches/keyguard-date.patch"
    git -C frameworks/base apply "$PWD/device/yuxin/k01/patches/shade-canvas.patch"
    device/yuxin/k01/install-kernel.py /absolute/kernel-out/arch/arm64/boot/Image.gz-dtb
    source build/envsetup.sh
    lunch lineage_k01-eng
    m bacon

The device layout follows the legacy MediaTek split between first-stage and second-stage fstab files used on le_x620. All eMMC offsets and screen parameters are specific to K01. The first build targets software graphics. Audio, radio, sensors, wireless, camera and hardware graphics need separate device validation. TWRP lives in android_device_yuxin_k01_twrp on twrp3.7.0.
