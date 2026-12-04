# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Virtual A/B + dynamic partitions + userspace fastboot
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

# Inherit from TWRP
$(call inherit-product, vendor/twrp/config/common.mk)

# Device
$(call inherit-product, device/google/tangorpro/device.mk)

PRODUCT_DEVICE       := tangorpro
PRODUCT_NAME         := twrp_tangorpro
PRODUCT_BRAND        := google
PRODUCT_MODEL        := Pixel Tablet
PRODUCT_MANUFACTURER := Google

PRODUCT_GMS_CLIENTID_BASE := android-google

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="tangorpro-user 16 BP4A.251205.006 release-keys"
# NOTE: set the fingerprint/description from the stock build you are targeting.
