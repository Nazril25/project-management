# Field Validation — FR-014: Membuat Tautan Pembayaran Satu Kali

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Acuan:** FR-014 & SRS Fitur 4

| Nama Field | Tipe Data / Bentuk | Wajib (Mandatory) | Aturan Validasi & Batasan | Pesan Error / Penanganan | Status Validasi |
| :--- | :--- | :---: | :--- | :--- | :--- |
| `nominal_donasi` | Numeric / Currency | Ya | Harus berupa angka positif > 0 sesuai aturan nominal minimum/maksimum yang disepakati. | `Nominal donasi harus lebih dari 0 dan sesuai ketentuan.` | Perlu konfirmasi nominal tetap vs fleksibel |
| `identitas_program` | String / ID Referensi | Ya | Harus merujuk pada ID program/donasi yang aktif di sistem. | `Program atau identitas donasi tidak valid.` | Perlu konfirmasi format referensi |
| `referensi_gateway` | String / ID | Ya (Post-API) | Disimpan dari respons Payment Gateway untuk penelusuran dan pencocokan FR-007. | `Referensi gateway tidak diterima.` | Bergantung kontrak API gateway |
| `url_tautan_pembayaran` | URL (`https://...`) | Ya (Post-API) | Hanya ditampilkan jika diterima dalam format URL valid dan dinyatakan berhasil oleh gateway. | `Gagal membuat tautan pembayaran. Silakan coba kembali.` | Bergantung dukungan API gateway |
| `masa_berlaku_tautan` | Timestamp / Durasi | Opsional/Ya | Mengikuti konfigurasi dukungan gateway dan keputusan BMT. | `Tautan telah kedaluwarsa.` | Perlu konfirmasi durasi masa berlaku |
| `status_tautan` | Enum | Ya | Contoh nilai: `dibuat`, `gagal`, `kedaluwarsa`, `digunakan`. Tidak otomatis mengubah status pembayaran menjadi berhasil sebelum FR-007. | `Status tautan tidak valid.` | Perlu konfirmasi daftar status final |
