#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

## Bluetooth
$(call soong_config_set,brcm_libbt,custom_bt_config,//device/xiaomi/once:once-libbt-vnd-config)

PRODUCT_PACKAGES += \
    libbt-vendor

## DRM
PRODUCT_PACKAGES += \
    liboemcrypto_shim \
    libsecmem_shim

## Init
PRODUCT_PACKAGES += \
    init.amlogic.wifi_buildin.rc \
    init.once.rc \
    init.recovery.once.rc

## Keylayout
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*.kl,$(LOCAL_PATH)/keylayout,$(TARGET_COPY_OUT_VENDOR)/usr/keylayout)

## BLE remote (recovery navigation)
PRODUCT_PACKAGES += \
    ble-remote-scanner

## Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service \
    android.hardware.keymaster@3.0-service.once.xml \
    unavailable_keystore_features.xml

## Soong Namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    device/amlogic/gx-common/compat/drm \
    hardware/broadcom/libbt \
    hardware/xiaomi

## Wi-Fi
PRODUCT_PACKAGES += \
    init.once.wifi_nvram.sh \
    once_wifi_nvram_symlink

## Inherit from the common tree product makefile
$(call inherit-product, device/amlogic/gx-common/gx.mk)

## Inherit from the proprietary files makefile
$(call inherit-product, vendor/xiaomi/once/once-vendor.mk)
