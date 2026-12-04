LOCAL_PATH := device/google/tangorpro

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

PRODUCT_PACKAGES += \
    otapreopt_script \
    update_engine \
    update_engine_sideload \
    update_verifier

PRODUCT_PACKAGES_DEBUG += update_engine_client

# Userspace fastboot (fastbootd) and boot control
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-service

# Health HAL (recovery)
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)

# Prebuilt kernel (from vendor_kernel_boot / boot of stock firmware)
ifneq ($(wildcard $(LOCAL_PATH)/prebuilt/Image),)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/Image:kernel
endif
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/dtb.img:dtb.img
