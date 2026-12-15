#!/usr/bin/env bash
# Membuka halaman informasi Chrome dan memeriksa operasi izin melalui AppOps.
# Pengubahan izin tetap dilakukan melalui layar Settings pada emulator.
set -u
DEVICE='10.0.2.2:5555'
adb -s "$DEVICE" shell am start -a android.settings.APPLICATION_DETAILS_SETTINGS -d package:com.android.chrome
printf '\n=== Catatan operasi izin Chrome (AppOps) ===\n'
adb -s "$DEVICE" shell cmd appops get com.android.chrome
