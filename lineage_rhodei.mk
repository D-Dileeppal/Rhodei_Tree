#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Lunaris AOSP Android 16 GMS product
WITH_GMS := true
PRODUCT_GMS_CLIENTID_BASE := android-motorola

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from rhodei device
$(call inherit-product, device/motorola/rhodei/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Google Mobile Services are included by default in this Lunaris build.
$(call inherit-product, vendor/pixel/gms/products/gms.mk)

# Use software DAP unless the device's stock audio config confirms hardware DAP.
USE_HWDAP := false
$(call inherit-product, hardware/dolby/dolby.mk)

PRODUCT_NAME := lineage_rhodei
PRODUCT_DEVICE := rhodei
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g62 5G

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="rhodei_g-user 13 T1SSIS33.1-75-7-16 3686b-585454 release-keys" \
    BuildFingerprint=motorola/rhodei_g/rhodei:13/T1SSIS33.1-75-7-16/3686b-585454:user/release-keys \
    DeviceProduct=rhodei_g

# Re-apply the Rhodei audio-effects config after all inherited products so a
# generic vendor audio_effects.xml cannot replace the Dolby DAP proxy mapping.
PRODUCT_COPY_FILES := $(filter-out %:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml,$(PRODUCT_COPY_FILES))
PRODUCT_COPY_FILES += \
    device/motorola/rhodei/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml
