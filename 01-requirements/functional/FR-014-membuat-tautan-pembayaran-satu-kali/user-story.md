# User Story — FR-014: Membuat Tautan Pembayaran Satu Kali

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Prioritas Usulan:** Could Have | **Tingkat Kesulitan:** 4 — Hard  
**Referensi:** FR-014 (Bersyarat), FR-007 (Verifikasi Status), NFR-001, NFR-002, NFR-003, NFR-005, NFR-007

---

## US-014-01: Pembuatan Tautan Pembayaran Satu Kali
- **Sebagai** Donatur atau Staf Internal yang berwenang,
- **Saya ingin** membuat tautan pembayaran satu kali untuk suatu donasi (apabila fitur disetujui dan didukung Payment Gateway),
- **Sehingga** proses pembayaran satu kali dapat dilakukan secara praktis melalui tautan yang valid.

### Acceptance Criteria (Gherkin)
- **Given** fitur FR-014 telah disetujui BMT dan didukung oleh Payment Gateway,
- **When** aktor memasukkan nominal serta informasi program donasi yang wajib lalu menekan tombol "Buat Tautan",
- **Then** sistem memvalidasi kelengkapan data dan meneruskan permintaan ke Payment Gateway.
- **And** jika gateway berhasil merespons, sistem menyimpan referensi gateway dan menampilkan URL tautan pembayaran yang valid.

---

## US-014-02: Penanganan Kegagalan atau Fitur Tidak Tersedia
- **Sebagai** Sistem Fitur 4,
- **Saya ingin** menyembunyikan opsi tautan jika belum disetujui/tidak didukung, serta menampilkan pesan gagal jika respons gateway tidak valid,
- **Sehingga** pengguna tidak pernah menerima tautan palsu atau menganggap pembayaran sudah berhasil.

### Acceptance Criteria (Gherkin)
- **Given** gateway gagal memproses permintaan atau mengembalikan URL tidak valid,
- **When** respons diterima oleh sistem,
- **Then** sistem mencatat kegagalan dan tidak menampilkan tautan seolah-olah berhasil dibuat.
- **And** setiap pembayaran yang dilakukan melalui tautan tetap wajib diverifikasi melalui FR-007.
