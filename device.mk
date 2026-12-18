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

## Keylayout (IR)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/Vendor_0001_Product_0001.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Vendor_0001_Product_0001.kl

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
include hardware/realtek/wlan/wlan.mk

## Inherit from the common tree product makefile
$(call inherit-product, device/amlogic/gx-common/gx.mk)

## Inherit from the proprietary files makefile
$(call inherit-product, vendor/xiaomi/once/once-vendor.mk)
