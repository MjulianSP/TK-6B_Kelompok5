#!/usr/bin/env bash
# Pemeriksaan identitas dan kapasitas dasar VM untuk TK-6B.
set -u
printf '\n=== Identitas VM ===\n'
pwd
whoami
hostname
date
printf '\n=== Kernel dan sumber daya VM ===\n'
uname -r
free -h
nproc
df -h
printf '\n=== Android Debug Bridge ===\n'
adb version
