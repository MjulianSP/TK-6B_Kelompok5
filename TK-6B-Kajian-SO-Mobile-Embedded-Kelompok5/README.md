# TK-6B – Kajian SO Mobile dan Embedded

Repository Kelompok 5, Kelas B, untuk mendokumentasikan perintah pemeriksaan dan demonstrasi Android Emulator pada tugas K-6 Sistem Operasi.

## Ruang lingkup

Praktik dilakukan pada Android Emulator yang dihubungkan ke VM Ubuntu melalui ADB. Portal Layanan Publik menggunakan starter kit yang disediakan untuk praktikum. Kelompok tidak membuat ulang aplikasi/backend dari awal.

Repository ini berisi:
- skrip shell yang merangkum perintah pemeriksaan yang benar-benar dijalankan;
- dokumentasi ringkasan hasil pengamatan;
- ringkasan log pengujian portal dan API.

**Catatan:** source code lengkap aplikasi/backend dari starter kit tidak disalin ke repository ini karena tidak dibuat oleh kelompok dan tidak tersedia di dokumen laporan yang diunggah. Bila dosen mengizinkan dan kelompok memiliki berkas starter kit asli, tambahkan secara terpisah sesuai ketentuan pembagian materi. Jangan mengunggah data pribadi, kata sandi, token, atau file database yang berisi data sensitif.

## Lingkungan praktik

- Host: Windows 11
- Hypervisor: VirtualBox 7.2.6
- VM: Ubuntu 26.04.1 LTS, kernel `7.0.0-38-generic`
- Hostname VM: `srv-mobile-250660121033`
- Android Emulator: AVD `hp-250660121033` (API 37)
- Koneksi ADB: `10.0.2.2:5555`
- Portal: `http://10.0.2.2:8080`

## Struktur repository

```text
scripts/
  01-periksa-lingkungan.sh
  02-periksa-backend.sh
  03-koneksi-adb-dan-portal.sh
  04-amati-proses-memori-cpu.sh
  05-periksa-baterai-dan-daya.sh
  06-periksa-izin-chrome.sh
  07-uji-endpoint-api.sh
docs/
  hasil-pengamatan.md
logs/
  ringkasan-log-demonstrasi.md
```

## Cara menggunakan

Jalankan perintah dari Terminal SSH VM Ubuntu. Untuk skrip yang membutuhkan emulator, pastikan Android Emulator aktif dan ADB dapat menjangkaunya.

```bash
chmod +x scripts/*.sh
./scripts/01-periksa-lingkungan.sh
./scripts/02-periksa-backend.sh
./scripts/03-koneksi-adb-dan-portal.sh
./scripts/04-amati-proses-memori-cpu.sh
./scripts/05-periksa-baterai-dan-daya.sh
./scripts/06-periksa-izin-chrome.sh
./scripts/07-uji-endpoint-api.sh
```

Catatan: skrip pengujian endpoint hanya melakukan permintaan GET. Pembuatan antrean tidak dijalankan otomatis agar tidak membuat antrean duplikat. Demonstrasi antrean dilakukan melalui portal Android Emulator.
