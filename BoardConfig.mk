DEVICE_PATH := device/google/tangorpro

# Allow building with missing deps (Pixel vendor HALs etc.)
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture (Tensor G2 / gs201)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_SUPPORTS_64_BIT_APPS := true
TARGET_IS_64_BIT := true

# Bootloader / platform
TARGET_BOOTLOADER_BOARD_NAME := tangorpro
TARGET_BOARD_PLATFORM := gs201
TARGET_SOC := gs201
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
BOARD_VENDOR := google

# A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    init_boot \
    vendor_boot \
    vendor_kernel_boot \
    dtbo \
    pvmfw \
    system \
    system_ext \
    system_dlkm \
    product \
    vendor \
    vendor_dlkm \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor
BOARD_USES_RECOVERY_AS_BOOT :=
TARGET_NO_RECOVERY := true

# Kernel: prebuilt (GKI), boot header v4
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_USE_LZ4 := true
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)

# Kernel cmdline / bootconfig (from gs201 BoardConfig-common.mk)
BOARD_KERNEL_CMDLINE += \
    console=ttySAC0,115200 \
    androidboot.console=ttySAC0 \
    printk.devkmsg=on \
    cgroup_disable=memory \
    rcupdate.rcu_expedited=1 rcu_nocbs=all \
    disable_dma32=on \
    at24.write_timeout=100 \
    log_buf_len=1024K
BOARD_BOOTCONFIG += androidboot.boot_devices=14700000.ufs
# tangorpro-specific (device/google/tangorpro/tangorpro/BoardConfig.mk)
BOARD_BOOTCONFIG += androidboot.load_modules_parallel=true
BOARD_KERNEL_CMDLINE += fips140.load_sequential=1 exynos_drm.load_sequential=1
BOARD_KERNEL_CMDLINE += swiotlb=noforce
TARGET_BOARD_KERNEL_HEADERS := device/google/tangorpro-kernel/kernel-headers

# Recovery lives in vendor_boot ramdisk (no dedicated recovery partition)
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
BOARD_BUILD_VENDOR_RAMDISK_IMAGE := true
BOARD_VENDOR_RAMDISK_FRAGMENTS := recovery
BOARD_VENDOR_RAMDISK_FRAGMENT.recovery.KERNEL_MODULE_DIRS :=

# Kernel modules loaded in recovery (vendor_kernel_boot.modules.load from stock)
# Populate with: tools/extract_stock.sh
TW_LOAD_VENDOR_MODULES := "$(shell cat $(DEVICE_PATH)/prebuilt/modules.load.recovery 2>/dev/null | tr '\n' ' ')"
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(shell cat $(DEVICE_PATH)/prebuilt/modules.load.recovery 2>/dev/null)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(DEVICE_PATH)/prebuilt/modules/*.ko)

# Partition sizes: device/google/tangorpro/tangorpro/BoardConfig.mk does NOT override any
# size, so these gs201 BoardConfig-common.mk values are the tangorpro values.
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_VENDOR_KERNEL_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 16777216
BOARD_PVMFWIMAGE_PARTITION_SIZE := 1048576
BOARD_FLASH_BLOCK_SIZE := 262144

# Dynamic partitions
BOARD_SUPER_PARTITION_SIZE := 8531214336
BOARD_SUPER_PARTITION_GROUPS := google_dynamic_partitions
BOARD_GOOGLE_DYNAMIC_PARTITIONS_SIZE := 8527020032
BOARD_GOOGLE_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    system system_dlkm system_ext product vendor vendor_dlkm
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm

# Filesystems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_USERDATAIMAGE_PARTITION_SIZE := 11796480000
BOARD_PERSISTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USES_METADATA_PARTITION := true
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USES_MKE2FS := true

# AVB
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := ABGR_8888
TARGET_RECOVERY_DEFAULT_ROTATION := ROTATION_LEFT
TARGET_USES_UEFI := false
BOARD_HAS_NO_SELECT_BUTTON := true
TARGET_USERIMAGES_SPARSE_EXT_DISABLED := false

# Verified boot / system-as-root
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# VNDK
BOARD_VNDK_VERSION := current
PRODUCT_FULL_TREBLE_OVERRIDE := true

# Security patch / version (override from stock if needed)
PLATFORM_VERSION := 16
PLATFORM_SECURITY_PATCH := 2127-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)

# ---------------- TWRP ----------------
TW_DEVICE_VERSION := tangorpro
TW_THEME := landscape_hdpi
TW_USE_TOOLBOX := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXTRA_LANGUAGES := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_FUSE_EXFAT := true
TW_INCLUDE_FUSE_NTFS := true
TW_NO_SCREEN_BLANK := false
# Brightness: panel0-backlight is the path AOSP recovery uses on gs201 devices.
# TW_MAX_BRIGHTNESS / TW_DEFAULT_BRIGHTNESS are deliberately NOT set: current TWRP
# then reads max_brightness from the same sysfs dir instead of using a guessed number.
# Only pin them after running tools/check_display.sh on a real device.
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
#TW_MAX_BRIGHTNESS := <value from max_brightness>
#TW_DEFAULT_BRIGHTNESS := <about half of max>
# Rotation: left unset (no TW_ROTATION). If the UI is sideways, add TW_ROTATION := 90 or 270.
#TW_ROTATION := 270
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_HAS_NO_RECOVERY_PARTITION := true
TW_NO_LEGACY_PROPS := true
TW_USE_NEW_MINADBD := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_FASTBOOTD := true
TW_FRAMERATE := 60
TW_SKIP_ADDITIONAL_FSTAB := true
TARGET_USES_MKE2FS := true
RECOVERY_SDCARD_ON_DATA := true
BOARD_HAS_NO_REAL_SDCARD := true
TARGET_RECOVERY_QCOM_RTC_FIX := false

# Decryption (FBE v2 + metadata encryption, Titan M2 keymint/weaver)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_METADATA_PARTITION := true
BOARD_USES_QCOM_FBE_DECRYPTION := false
PRODUCT_ENFORCE_VINTF_MANIFEST := true
TW_USE_FSCRYPT_POLICY := 2

# Debug
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

# System properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
