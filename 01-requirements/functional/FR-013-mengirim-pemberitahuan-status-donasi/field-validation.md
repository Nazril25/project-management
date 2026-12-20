# Field Validation — FR-013: Mengirim Pemberitahuan Status Donasi

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Acuan:** FR-013 & SRS Fitur 4

| Nama Field | Tipe Data / Bentuk | Wajib (Mandatory) | Aturan Validasi & Batasan | Pesan Error / Penanganan | Status Validasi |
| :--- | :--- | :---: | :--- | :--- | :--- |
| `penerima` | String / Object (Identitas & Kontak Donatur) | Ya | Harus merujuk pada donatur yang terkait langsung dengan ID transaksi/donasi; format kontak harus sesuai kanal yang dipilih. | `Kontak penerima tidak valid atau tidak ditemukan untuk transaksi ini.` | Perlu konfirmasi sumber & validitas kontak |
| `jenis_status` | Enum / Kode Status | Ya | Hanya status yang telah disepakati BMT (mis. terverifikasi berhasil, gagal, pending, dijeda, dibatalkan) yang boleh memicu pengiriman. | `Status tidak termasuk dalam daftar pemicu pemberitahuan.` | Perlu konfirmasi daftar status final |
| `isi_pesan` | Text | Ya | Informasi harus sesuai dengan status aktual; **dilarang** mengandung pernyataan "berhasil" jika `jenis_status` belum terverifikasi (`FR-007`). | `Template atau isi pesan tidak sesuai dengan status transaksi.` | Perlu konfirmasi template BMT |
| `kanal_pengiriman` | Enum / Kode Kanal | Ya | Harus menggunakan kanal komunikasi yang telah disetujui secara resmi (tidak diasumsikan sebelum disepakati). | `Kanal pengiriman belum dikonfigurasi atau tidak diizinkan.` | Perlu konfirmasi kanal (WA/Email/SMS/dll) |
| `waktu_pengiriman` | Timestamp (ISO-8601) | Ya | Diisi otomatis saat pesan dikirim/dijadwalkan sesuai aturan waktu pemicu. | `Format waktu pengiriman tidak valid.` | Perlu konfirmasi aturan *real-time* vs terjadwal |
| `hasil_pengiriman` | Enum + Text (Status & Respons) | Ya (Post-send) | Mencatat status `berhasil`, `gagal`, atau `belum_diketahui` beserta kode/catatan respons dari layanan kanal jika didukung. | `Gagal mencatat respons kanal; simpan ke log error.` | Perlu konfirmasi detail log & kebijakan *retry* |
