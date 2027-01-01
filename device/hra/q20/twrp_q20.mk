#
# Copyright (C) 2026 The OrangeFox Recovery Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#

# Inherit from common 64-bit and AOSP base
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# OrangeFox common config
$(call inherit-product, vendor/twrp/config/common.mk)

# Q20 device config
$(call inherit-product, device/hra/q20/device.mk)

# Device identifiers
PRODUCT_RELEASE_NAME := Q20
PRODUCT_DEVICE := q20
PRODUCT_NAME := twrp_q20
PRODUCT_BRAND := HuaRuiAn
PRODUCT_MODEL := PF135
PRODUCT_MANUFACTURER := HuaRuiAn
