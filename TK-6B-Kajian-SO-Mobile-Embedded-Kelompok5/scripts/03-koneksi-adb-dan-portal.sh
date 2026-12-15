#!/usr/bin/env bash
# Menghubungkan ADB VM ke emulator dan membuka portal pada Chrome emulator.
set -u
DEVICE='10.0.2.2:5555'
PORTAL='http://10.0.2.2:8080'
adb connect "$DEVICE"
adb devices -l
adb -s "$DEVICE" shell am start -a android.intent.action.VIEW -d "$PORTAL"
