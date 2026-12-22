# User Story — FR-013: Mengirim Pemberitahuan Status Donasi

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Prioritas Usulan:** Should Have | **Tingkat Kesulitan:** 3 — Medium  
**Referensi:** FR-013, FR-007 (Verifikasi Status), NFR-001, NFR-002, NFR-003, NFR-005, NFR-007

---

## US-013-01: Identifikasi Pemicu Pemberitahuan Status Donasi
- **Sebagai** Sistem Fitur 4,
- **Saya ingin** mengevaluasi setiap perubahan kondisi atau status donasi/pembayaran berdasarkan aturan pemicu yang telah disepakati,
- **Sehingga** hanya status yang relevan (terutama hasil verifikasi FR-007) yang memicu pengiriman pemberitahuan kepada donatur.

### Acceptance Criteria (Gherkin)
- **Given** data donasi/transaksi tersedia dan telah diperbarui oleh proses terkait (FR-007),
- **When** status donasi atau pembayaran berubah,
- **Then** sistem memeriksa apakah status tersebut termasuk daftar status yang wajib diberitahukan.
- **And** jika status masih `pending` atau belum terverifikasi, sistem tidak mengirim pesan yang menyatakan pembayaran berhasil.

---

## US-013-02: Penyusunan dan Pengiriman Pemberitahuan ke Donatur
- **Sebagai** Donatur,
- **Saya ingin** menerima pemberitahuan yang akurat mengenai status donasi atau pembayaran saya melalui kanal komunikasi yang disepakati,
- **Sehingga** saya mengetahui kepastian transaksi donasi saya secara transparan.

### Acceptance Criteria (Gherkin)
- **Given** sistem mendeteksi status yang memerlukan pemberitahuan dan kontak donatur valid tersedia,
- **When** sistem menyiapkan isi pesan sesuai jenis status,
- **Then** isi pemberitahuan harus selaras dengan status aktual dan tidak menyesatkan.
- **And** pemberitahuan dikirim melalui kanal komunikasi yang telah disetujui.

---

## US-013-03: Pencatatan Hasil Pengiriman (Audit Log)
- **Sebagai** Staf Internal Baitulmal Tazkia (berhak akses),
- **Saya ingin** sistem mencatat hasil pengiriman pemberitahuan (berhasil/gagal/belum diketahui) beserta waktu dan respons kanal,
- **Sehingga** saya dapat menelusuri riwayat komunikasi jika terjadi kegagalan pengiriman.

### Acceptance Criteria (Gherkin)
- **Given** sistem telah memicu pengiriman pesan melalui kanal eksternal,
- **When** layanan kanal mengembalikan respons pengiriman atau terjadi kegagalan,
- **Then** sistem menyimpan status pengiriman dan catatan responsnya.
- **And** percobaan ulang (*retry*) hanya dilakukan apabila kebijakan *retry* telah disepakati.
