# TWRP device tree — Google Pixel Tablet (tangorpro)

Tensor G2 (gs201), UFS, A/B + Virtual A/B, dynamic partitions (super), GKI boot header v4,
`init_boot` + `vendor_boot` + `vendor_kernel_boot`; recovery ramdisk lives in `vendor_boot`.

## Build
    repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b <newest twrp-* branch>
    repo sync
    git clone <this repo> device/google/tangorpro
    tools/extract_stock.sh /path/to/tangorpro-factory.zip     # fills prebuilt/
    . build/envsetup.sh
    lunch twrp_tangorpro-eng
    mka vendorbootimage

Flash with `fastboot flash vendor_boot out/target/product/tangorpro/vendor_boot.img`
(unlocked bootloader), or test first with `fastboot boot` where supported. Back up first.

## Taken from AOSP (device/google/gs201 BoardConfig-common.mk, device/google/tangorpro)
Arch/CPU variants, kernel cmdline, `androidboot.boot_devices=14700000.ufs`, partition sizes,
super size 8531214336, userdata f2fs, boot header v4, pixel format ABGR_8888,
default recovery rotation ROTATION_LEFT.

## NOT verified: check on a real device
- Brightness: path is AOSP-recovery-confirmed; max is auto-read (not hardcoded). Rotation unset by default. Run tools/check_display.sh to pin values
- Titan M2 binaries are confirmed (gs201-sepolicy file_contexts); service args/user/group are not: copy from stock /vendor/etc/init if decryption fails
- Sizes: confirmed, tangorpro overrides none of the gs201 values
- fstab flags: diff recovery.fstab against prebuilt/stock.fstab
- USB controller, module load list, build fingerprint / security patch (set to your stock build)
- Decryption with a lockscreen set on Android 14+ is still WIP for Pixel 6/7-class devices
