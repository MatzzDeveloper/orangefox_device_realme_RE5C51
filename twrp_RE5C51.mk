#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit from RE5C51 device configuration
$(call inherit-product, device/realme/RE5C51/device.mk)

# Inherit some common TWRP/OrangeFox stuff
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identifier
PRODUCT_DEVICE := RE5C51
PRODUCT_NAME := twrp_RE5C51
PRODUCT_BRAND := realme
PRODUCT_MODEL := RMX3765
PRODUCT_MANUFACTURER := realme

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="ums9230_hulk-user 15 AP3A.240905.015.A2 21 release-keys"

BUILD_FINGERPRINT := realme/RMX3765/RE5C51:15/AP3A.240905.015.A2/T.R4T2.1794553682:user/release-keys
