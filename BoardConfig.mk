#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm7225-common
include device/samsung/sm7225-common/BoardConfigCommon.mk

DEVICE_PATH := device/samsung/gts7xllite

# Kernel is built from source. Rolling back to stock binaries would need
# TARGET_PREBUILT_KERNEL plus the prebuilt DTBIMAGE/DTBOIMAGE paths.
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_DTBO_CFG              := $(DEVICE_PATH)/dtboimg.cfg

# No kernel modules at all: nothing functional was ever loaded from them
# (the stock .ko blobs don't match the source-built kernel and their only
# consumer was debug/broadcast-legacy drivers). The vendor/lib/modules dir
# and the modules.load mechanism are gone; everything is built in.
BOARD_RECOVERY_RAMDISK_KERNEL_MODULES_LOAD :=
RECOVERY_KERNEL_MODULES :=

BOARD_NAME := SRPUA05O009

# Display
TARGET_SCREEN_DENSITY := 340

# OTA assert
TARGET_OTA_ASSERT_DEVICE := gts7xllite

# Recovery
TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt
TARGET_RECOVERY_DEFAULT_ROTATION := ROTATION_RIGHT
TARGET_RECOVERY_DEFAULT_TOUCH_ROTATION := ROTATION_RIGHT

# SELinux
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private

# Security patch (from stock vendor/build.prop)
VENDOR_SECURITY_PATCH := 2025-06-01

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# VINTF
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/configs/manifest.xml

# Private AVB signing (local only; falls back to test keys otherwise)
ifneq ($(wildcard vendor/lineage-priv/keys/avb.pem),)
BOARD_AVB_KEY_PATH := vendor/lineage-priv/keys/avb.pem
BOARD_AVB_ALGORITHM := SHA256_RSA2048
BOARD_AVB_RECOVERY_KEY_PATH := vendor/lineage-priv/keys/avb_recovery.pem
BOARD_AVB_SYSTEM_KEY_PATH := vendor/lineage-priv/keys/avb_system.pem
endif
