#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/once

## Bootanimation
TARGET_BOOTANIMATION_HALF_RES := false

## Bootloader
TARGET_BOOTLOADER_BOARD_NAME := once
# The stock bootloader is bypassed and passes no AVB state
BOARD_KERNEL_CMDLINE += androidboot.vbmeta.device_state=unlocked
BOARD_KERNEL_CMDLINE += androidboot.verifiedbootstate=orange

## DTB
TARGET_DTB_NAME := gxl_s905x_once
TARGET_DTBO_NAME := android_overlay_dt
BOARD_KERNEL_SEPARATED_DTBO := true

## Kernel
TARGET_KERNEL_PLATFORM_TARGET := once
TARGET_KERNEL_SOURCE := vendor/xiaomi/once-build

## Kernel Modules
BOOT_KERNEL_MODULES := $(strip $(shell cat $(DEVICE_PATH)/vendor_boot.modules.load))
RECOVERY_KERNEL_MODULES := $(BOOT_KERNEL_MODULES)

BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(BOOT_KERNEL_MODULES)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/vendor_dlkm.modules.load))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(BOOT_KERNEL_MODULES)

## Partitions
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1342177280
# Match the device DT partition table: vendor is 100 MiB and odm is
# 20 MiB on this eMMC. The previous vendor size and the gx-common odm
# default (128 MiB) were larger than the partitions, so the built
# images overflowed them and could not be flashed.
BOARD_VENDORIMAGE_PARTITION_SIZE := 104857600
BOARD_ODMIMAGE_PARTITION_SIZE := 20971520

# Keep stock /dev/dtb untouched by OTAs. This box boots through the stock-u-boot
# secure-boot bypass, which depends on the stock signed dtb (partition table +
# display). Writing the LineageOS kernel FDT to /dev/dtb bricks it, so exclude
# the dtb from the OTA RADIO images (see device/amlogic/common/build/tasks/dtb.mk).
TARGET_OTA_SKIP_DTB := true

## Logo
# The bootloader draws the logo at 24 bpp
LOGO_FILES_OVERRIDE := $(DEVICE_PATH)/logo

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

## SELinux
include hardware/xiaomi/sepolicy/SEPolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

## Wi-Fi
# brcmfmac has no Android vendor extensions: use the emulator's Wi-Fi HAL,
# which only speaks plain nl80211.
BOARD_WLAN_DEVICE := emulator
WIFI_DRIVER_SOCKET_IFACE := wlan0

## Include the common tree BoardConfig makefile
include device/amlogic/gx-common/BoardConfigCommon.mk

# Sign boot.img like recovery. On this secure-boot box we boot unsigned images
# through the stock-u-boot staged-bootm bypass, which skips aml_sec_boot_check
# but NOT the vbmeta public-key check. recovery.img is signed (BOARD_AVB_RECOVERY_*
# in device/amlogic/common/BoardConfigAmlogic.mk) and boots fine; boot.img had no
# BOARD_AVB_BOOT_* so its vbmeta was algorithm NONE (no embedded key) and the
# bootloader halted with "aml log: no key found / fail 1627". Mirror recovery so
# boot.img carries a key the bootloader accepts. After the gx-common include so
# AVB_CUSTOM_* are defined.
BOARD_AVB_BOOT_KEY_PATH := $(AVB_CUSTOM_KEY_PATH)
BOARD_AVB_BOOT_ALGORITHM := $(AVB_CUSTOM_ALGORITHM)
BOARD_AVB_BOOT_ROLLBACK_INDEX := 0
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3

## Include the proprietary BoardConfig makefile
include vendor/xiaomi/once/BoardConfigVendor.mk
