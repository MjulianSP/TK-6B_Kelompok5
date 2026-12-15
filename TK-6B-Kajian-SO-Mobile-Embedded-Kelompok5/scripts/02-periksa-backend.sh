#!/usr/bin/env bash
# Memastikan backend Layanan Publik siap dipakai dalam demonstrasi Android.
set -u
printf '\n=== Status layanan ===\n'
systemctl is-active nginx layanan-api
printf '\n=== Status API ===\n'
curl -i --max-time 10 http://localhost/api/status
