#
# Copyright (C) 2026 The OrangeFox Recovery Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#

DEVICE_PATH := device/hra/q20

# API / VNDK
PRODUCT_SHIPPING_API_LEVEL := 30
PRODUCT_TARGET_VNDK_VERSION := 30

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# A/B (non-virtual A/B, boot-as-recovery)
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    product \
    system \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor

# Device assert
TARGET_OTA_ASSERT_DEVICE := Q20,PF135,tb8788p1_64_bsp

# Recovery properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop

# Recovery packages
PRODUCT_PACKAGES += \
    android.hardware.boot@1.1-impl \
    bootctrl.default \
    bootctrl.default.recovery \
    fastbootd \
    android.hardware.fastboot@1.0-impl-mock \
    android.hardware.fastboot@1.0-impl-mock.recovery

# Ensure e2fsdroid/mke2fs support for ext4 and f2fs tools
TARGET_RECOVERY_DEVICE_MODULES += \
    libext2_blkid \
    libext2_com_err \
    libext2_e2p \
    libext2fs \
    libext2_misc \
    libext2_quota \
    libext2_uuid

# Copy recovery ramdisk extras
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab
