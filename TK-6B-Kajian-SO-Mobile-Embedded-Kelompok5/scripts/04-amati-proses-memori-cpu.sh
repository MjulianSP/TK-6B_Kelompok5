#!/usr/bin/env bash
# Mengamati proses utama, memori, serta proses/CPU Android.
set -u
DEVICE='10.0.2.2:5555'
printf '\n=== Proses utama Android ===\n'
adb -s "$DEVICE" shell ps -A | grep -E 'init|zygote|system_server'
printf '\n=== Informasi memori Android ===\n'
adb -s "$DEVICE" shell cat /proc/meminfo | head -15
printf '\n=== Proses dan penggunaan CPU Android ===\n'
adb -s "$DEVICE" shell top -b -n 1 | head -20
