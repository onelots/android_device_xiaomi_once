#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/once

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
BOARD_VENDORIMAGE_PARTITION_SIZE := 268435456

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

## Wi-Fi
BOARD_WLAN_DEVICE := realtek
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_rtl
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_rtl
WIFI_DRIVER_SOCKET_IFACE := wlan0

## SELinux (DNM: permissive while bringing up; policies incomplete)
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive

# DNM: bringup debug. Route the kernel log to the framebuffer
# console (tty0) on top of the serial port, and stop the kernel from
# hiding or rate-limiting messages, so a box with no serial port and
# a blank screen still shows where boot dies.
BOARD_KERNEL_CMDLINE += console=tty0 ignore_loglevel printk.devkmsg=on
SELINUX_IGNORE_NEVERALLOWS := true

## Include the common tree BoardConfig makefile
include device/amlogic/gx-common/BoardConfigCommon.mk

## Include the proprietary BoardConfig makefile
include vendor/xiaomi/once/BoardConfigVendor.mk
