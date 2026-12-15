# Ringkasan Log Demonstrasi Layanan Publik

Ringkasan berikut disalin dari hasil pengujian yang dicatat pada laporan TK-6B.

| Pengujian | Hasil |
|---|---|
| Nginx dan layanan-api | `active` |
| `GET /api/status` | HTTP 200 OK |
| `GET /api/warga?id=W00001` | HTTP 200 OK; data warga uji ditemukan |
| `GET /api/warga?id=W99999` | HTTP 404 Not Found; ID warga tidak ditemukan |
| `POST /api/antrean` melalui portal | HTTP 201; antrean berhasil dibuat |
| Pengiriman antrean berulang | HTTP 409; antrean sudah tercatat |
| `GET /api/notifikasi` | HTTP 200 OK |

Portal dibuka dari Chrome pada Android Emulator melalui `http://10.0.2.2:8080`. Tidak ada POST antrean yang dijalankan oleh skrip repository; pengujian tersebut dilakukan melalui antarmuka portal.
