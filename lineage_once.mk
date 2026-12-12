#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Not set in time to check, so set before everything else
PRODUCT_IS_ATV := true

# Inherit some common AOSP stuff
$(call inherit-product, device/google/atv/products/atv_base.mk)

# Inherit some common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_tv.mk)

# Inherit device configuration
$(call inherit-product, $(LOCAL_PATH)/device.mk)

## Device identifier. This must come after all inclusions
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := once
PRODUCT_GMS_CLIENTID_BASE := android-once-tv
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := MIBOX3
PRODUCT_NAME := lineage_once

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="once-user 9 PI 3934 release-keys" \
    BuildFingerprint=Xiaomi/once/once:9/PI/3934:user/release-keys \
    DeviceName=once \
    DeviceProduct=once \
    SystemDevice=once \
    SystemName=once
