# Ringkasan Hasil Pengamatan TK-6B

Nilai di bawah merupakan hasil yang tercatat pada saat pengamatan di Android Emulator, bukan nilai tetap untuk semua kondisi.

## Proses Android

Terlihat proses `init`, `zygote64`, `system_server`, dan `webview_zygote`. Pengamatan dilakukan melalui `ps -A` dari ADB.

## Memori dan CPU Android

- `MemTotal`: sekitar 4.007.044 kB.
- `MemAvailable`: sekitar 2.306.356 kB.
- `top`: 296 task, dengan 1 proses berjalan dan 295 proses tidur pada saat pengambilan data.

## Baterai dan daya Android Emulator

- Level baterai virtual: 100%.
- Tegangan yang ditampilkan: 5.000 mV.
- Suhu: 25°C.
- Perangkat dalam kondisi `Awake`.
- `low_power`: 0 (Battery Saver tidak aktif).

Data baterai berasal dari baterai virtual emulator, bukan pengukuran konsumsi daya perangkat fisik.

## Izin Chrome

Pemeriksaan di Settings emulator menunjukkan:
- Lokasi: diizinkan saat aplikasi digunakan.
- Notifikasi: diizinkan.
- Perangkat sekitar: diizinkan untuk menjaga aplikasi tetap berjalan.
- Kamera, kontak, dan mikrofon: tidak diizinkan.

AppOps digunakan sebagai pemeriksaan tambahan. Status `ignore` pada AppOps tidak selalu sama dengan status izin yang tampil pada halaman Permissions.
