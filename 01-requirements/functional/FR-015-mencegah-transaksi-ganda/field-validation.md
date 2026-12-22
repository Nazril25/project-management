# Field Validation — FR-015: Mencegah Transaksi Ganda

**Versi:** 1.0 | **Status:** Draft untuk Review dan Validasi Klien  
**Acuan:** FR-015 & SRS Fitur 4

| Nama Field | Tipe Data / Bentuk | Wajib (Mandatory) | Aturan Validasi & Batasan | Pesan Error / Penanganan | Status Validasi |
| :--- | :--- | :---: | :--- | :--- | :--- |
| `referensi_transaksi` | String / ID Unik | Ya | Harus unik untuk setiap transaksi; digunakan sebagai acuan penelusuran lintas proses. | `Referensi transaksi wajib tersedia dan valid.` | Perlu konfirmasi format & pembentuk |
| `kunci_idempotensi` | String / Token | Opsional / Ya | Jika digunakan, permintaan dengan kunci yang sama dalam masa berlaku aktif tidak boleh membuat catatan baru. | `Permintaan duplikat terdeteksi; menggunakan hasil transaksi sebelumnya.` | Perlu konfirmasi masa simpan & dukungan gateway |
| `status_pemrosesan` | Enum / Kode Status | Ya | Membedakan `belum_diproses`, `sedang_diproses`, `selesai`, atau `gagal`. | `Status pemrosesan tidak valid.` | Perlu konfirmasi daftar status final |
| `waktu_permintaan` | Timestamp (ISO-8601) | Ya | Mencatat waktu permintaan awal dan permintaan ulang untuk audit trail. | `Format waktu permintaan tidak valid.` | Perlu konfirmasi zona waktu |
| `hasil_pemeriksaan_duplikasi` | Enum / Indikator | Ya | Nilai indikator: `permintaan_baru` atau `sudah_pernah_diproses`. | `Gagal memeriksa duplikasi; hentikan pembuatan transaksi baru.` | Perlu konfirmasi aturan *concurrency* |
