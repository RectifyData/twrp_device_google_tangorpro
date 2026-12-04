#!/usr/bin/env bash
# Run with the tablet booted into Android (adb) or into your first TWRP build.
# Prints the values BoardConfig.mk needs for brightness and rotation.
set -u
sh() { adb shell "$@" 2>/dev/null; }
echo "== backlight devices =="
sh 'ls /sys/class/backlight/ /sys/class/leds/ | grep -i -E "backlight|panel"'
for d in /sys/class/backlight/*; do
  echo "-- $d"
  sh "echo -n 'max_brightness: '; cat $d/max_brightness; echo -n 'brightness: '; cat $d/brightness"
done
echo "== display size / rotation (Android only) =="
sh 'wm size; dumpsys display | grep -m3 -E "mCurrentOrientation|rotation|naturalWidth"'
echo "== framebuffer geometry =="
sh 'cat /sys/class/graphics/fb0/virtual_size 2>/dev/null'
cat <<'T'
-> Set TW_MAX_BRIGHTNESS to max_brightness, TW_DEFAULT_BRIGHTNESS to ~half of it.
-> If TWRP shows sideways, set TW_ROTATION := 90 (try 270 if upside down).
T
