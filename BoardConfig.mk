#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/once

## Bootanimation
TARGET_BOOTANIMATION_HALF_RES := false

## Bootloader
TARGET_BOOTLOADER_BOARD_NAME := once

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

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

## Wi-Fi
# brcmfmac has no Android vendor extensions: use the emulator's Wi-Fi HAL,
# which only speaks plain nl80211.
BOARD_WLAN_DEVICE := emulator
WIFI_DRIVER_SOCKET_IFACE := wlan0

## Include the common tree BoardConfig makefile
include device/amlogic/gx-common/BoardConfigCommon.mk

## Include the proprietary BoardConfig makefile
include vendor/xiaomi/once/BoardConfigVendor.mk
