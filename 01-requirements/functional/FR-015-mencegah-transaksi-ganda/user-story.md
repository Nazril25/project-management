# User Story — FR-015: Mencegah Transaksi Ganda

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Prioritas Usulan:** Must Have | **Tingkat Kesulitan:** 4 — Hard  
**Referensi:** FR-015, FR-006, FR-007, NFR-001, NFR-002, NFR-003, NFR-005, NFR-007

---

## US-015-01: Pemeriksaan Idempotensi & Referensi Unik
- **Sebagai** Sistem Fitur 4,
- **Saya ingin** memeriksa referensi transaksi atau kunci idempotensi sebelum membuat catatan transaksi baru,
- **Sehingga** permintaan yang diulang (termasuk akibat klik ganda, *timeout*, atau *retry*) tidak menghasilkan transaksi donasi ganda.

### Acceptance Criteria (Gherkin)
- **Given** sebuah permintaan pembayaran atau pencatatan transaksi masuk ke sistem,
- **When** sistem membaca referensi transaksi atau kunci idempotensi,
- **Then** jika referensi belum pernah diproses, sistem memproses transaksi dan menyimpan referensinya.
- **And** jika referensi sudah pernah diproses, sistem **tidak** membuat catatan duplikat dan mengembalikan hasil/referensi transaksi yang sama.

---

## US-015-02: Penanganan Timeout & Pemulihan Kegagalan Integrasi
- **Sebagai** Staf Internal / Tim Teknis,
- **Saya ingin** sistem mempertahankan status yang dapat ditelusuri ketika terjadi *timeout* atau kegagalan integrasi tanpa langsung membuat transaksi baru,
- **Sehingga** konsistensi data transaksi tetap terjaga dan sesuai dengan hasil verifikasi FR-007.

### Acceptance Criteria (Gherkin)
- **Given** pengiriman permintaan pertama mengalami *timeout* dan permintaan ulang masuk dengan referensi yang sama,
- **When** sistem memeriksa status pemrosesan referensi tersebut,
- **Then** sistem mempertahankan status sebelumnya untuk ditelusuri tanpa menggandakan catatan dan tanpa mengubah status menjadi berhasil sebelum verifikasi FR-007.
