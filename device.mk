#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

## Bluetooth
$(call soong_config_set,brcm_libbt,custom_bt_config,//device/xiaomi/once:once-libbt-vnd-config)

PRODUCT_PACKAGES += \
    libbt-vendor

## Init
PRODUCT_PACKAGES += \
    init.amlogic.wifi_buildin.rc \
    init.recovery.once.rc

## Keylayout
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*.kl,$(LOCAL_PATH)/keylayout,$(TARGET_COPY_OUT_VENDOR)/usr/keylayout)

## BLE remote (recovery navigation)
PRODUCT_PACKAGES += \
    ble-remote-scanner

## Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1-service

## Soong Namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    hardware/broadcom/libbt \
    hardware/xiaomi

## Wi-Fi
PRODUCT_PACKAGES += \
    init.once.wifi_nvram.sh \
    once_wifi_nvram_symlink

# The stock-u-boot secure-boot bypass boots our signed boot.img but passes no
# androidboot.vbmeta.* state, so first-stage init AVB-verifies system/vendor/odm,
# fails and reboots. gx-common selects a no-AVB fstab when TARGET_HAS_TEE=false.
# Set it BEFORE the gx.mk inherit so gx.mk reads it.
TARGET_HAS_TEE := false

## Inherit from the common tree product makefile
$(call inherit-product, device/amlogic/gx-common/gx.mk)

## Inherit from the proprietary files makefile
$(call inherit-product, vendor/xiaomi/once/once-vendor.mk)
