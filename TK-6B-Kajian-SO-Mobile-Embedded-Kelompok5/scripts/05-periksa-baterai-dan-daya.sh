#!/usr/bin/env bash
# Memeriksa kondisi baterai virtual dan status pengelolaan daya Android.
set -u
DEVICE='10.0.2.2:5555'
printf '\n=== Kondisi baterai ===\n'
adb -s "$DEVICE" shell dumpsys battery
printf '\n=== Status daya dan wake lock ===\n'
adb -s "$DEVICE" shell dumpsys power | grep -E 'mWakefulness=|mIsPowered=|mPlugType=|mBatteryLevel=|mWakeLockSummary='
printf '\n=== Status Battery Saver (0 = tidak aktif) ===\n'
adb -s "$DEVICE" shell settings get global low_power
