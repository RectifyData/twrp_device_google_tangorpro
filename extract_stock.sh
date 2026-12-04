#!/usr/bin/env bash
# Usage: tools/extract_stock.sh <tangorpro-factory-image.zip>
# Pulls prebuilts out of Google's factory image (developers.google.com/android/images -> tangorpro).
# Requires: unpack_bootimg.py (AOSP system/tools/mkbootimg) in PATH/cwd, lz4, cpio, unzip.
set -euo pipefail
ZIP="${1:?factory image zip}"
OUT="$(cd "$(dirname "$0")/.." && pwd)/prebuilt"
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
mkdir -p "$OUT/modules"
unzip -q "$ZIP" -d "$W"
inner=$(find "$W" -name 'image-tangorpro-*.zip' | head -1)
unzip -q "$inner" -d "$W/img"
cp "$W/img/dtbo.img" "$OUT/dtbo.img"
python3 unpack_bootimg.py --boot_img "$W/img/boot.img" --out "$W/boot"
cp "$W/boot/kernel" "$OUT/Image"
python3 unpack_bootimg.py --boot_img "$W/img/vendor_boot.img" --out "$W/vb"
cp "$W/vb/dtb" "$OUT/dtb.img"
python3 unpack_bootimg.py --boot_img "$W/img/vendor_kernel_boot.img" --out "$W/vkb"
mkdir "$W/vkb_rd"
(cd "$W/vkb_rd" && lz4 -dc "$W/vkb/vendor_ramdisk00" | cpio -idm)
find "$W/vkb_rd" -name '*.ko' -exec cp {} "$OUT/modules/" \;
cp "$(find "$W/vkb_rd" -name modules.load | head -1)" "$OUT/modules.load.recovery"
f=$(find "$W/vkb_rd" "$W/vb" -name 'fstab.*' 2>/dev/null | head -1 || true)
[ -n "$f" ] && cp "$f" "$OUT/stock.fstab"
echo "Done -> $OUT"
