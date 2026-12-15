#!/usr/bin/env bash
# Pengujian GET endpoint API yang dicatat dalam laporan TK-6B.
# W00001 adalah data uji yang tersedia; W99999 digunakan untuk uji ID tidak ditemukan.
set -u
printf '\n=== API status ===\n'
curl -i --max-time 10 http://localhost/api/status
printf '\n=== Data warga W00001 ===\n'
curl -i --max-time 10 'http://localhost/api/warga?id=W00001'
printf '\n=== ID warga tidak ditemukan (W99999) ===\n'
curl -i --max-time 10 'http://localhost/api/warga?id=W99999'
