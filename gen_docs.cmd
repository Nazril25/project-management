@echo off
set "BASE=01-requirements\functional"
set "F13=%%BASE%%\FR-013-rekonsiliasi-manual-dan-whatsapp"
set "F14=%%BASE%%\FR-014-pencatatan-donasi-ke-kelompok-hulu"
set "F15=%%BASE%%\FR-015-pencatatan-jejak-audit-rekonsiliasi"

mkdir "%%F13%%\ui-mockup" >nul 2>&1
mkdir "%%F14%%\ui-mockup" >nul 2>&1
mkdir "%%F15%%\ui-mockup" >nul 2>&1

(
echo # FR-013: Rekonsiliasi Manual dan WhatsApp
echo.
echo **User Story**
echo Sebagai staf keuangan/penghimpunan, saya ingin mencocokkan bukti transfer/mutasi secara manual dan mengirim konfirmasi status via WhatsApp secara terverifikasi, agar rekonsiliasi akurat dan donatur mendapat kabar yang valid.
echo.
echo **Acceptance Criteria**
echo - Given bukti transfer valid dan belum direkonsiliasi, When staf menandai MATCHED, Then status diperbarui, audit log tercatat, dan notifikasi WhatsApp terkirim sekali.
echo - Given transaksi sudah berstatus MATCHED atau duplikat, When staf memproses ulang, Then sistem memblokir pencatatan ganda dan menandai DUPLICATE.
) > "%%F13%%\user-story.md"

(
echo # Field Validation - FR-013
echo.
echo - reference_id: wajib, string unik 8-64 karakter
echo - payment_status: wajib, enum PENDING, MATCHED, MISMATCH, DUPLICATE
echo - channel: wajib, enum WHATSAPP, BANK_TRANSFER, QRIS, VA
echo - proof_hash: wajib untuk rekonsiliasi manual, SHA-256 hex
echo - actor_id: wajib, ID staf yang memverifikasi
) > "%%F13%%\field-validation.md"

(
echo [FR-013 UI MOCKUP - REKONSILIASI & WA]
echo +-------------------------------------------------------+
echo | Reference ID   | Nominal    | Status     | Aksi    |
echo | INV-2026-001   | Rp 250.000 | MISMATCH   | [Match] |
echo +-------------------------------------------------------+
echo [x] Kirim notifikasi WhatsApp setelah verifikasi
echo [Simpan Rekonsiliasi]   [Tandai Duplikat]
) > "%%F13%%\ui-mockup\wireframe.txt"

(
echo # FR-014: Pencatatan Donasi ke Kelompok Hulu
echo.
echo **User Story**
echo Sebagai sistem kanal pembayaran/settlement, saya ingin meneruskan data donasi terverifikasi ke modul kelompok hulu secara idempoten, agar rekap program dan donasi berulang tetap sinkron.
echo.
echo **Acceptance Criteria**
echo - Given pembayaran berstatus PAID/SETTLED dengan reference_id baru, When dikirim ke kelompok hulu, Then tercatat sekali dengan status SYNCED.
echo - Given payload sama dikirim ulang, When diterima, Then diabaikan sebagai idempotent replay tanpa menambah nominal.
) > "%%F14%%\user-story.md"

(
echo # Field Validation - FR-014
echo.
echo - reference_id: wajib, unik per transaksi
echo - program_id: wajib, program aktif di kelompok hulu
echo - amount: wajib, desimal > 0
echo - settlement_status: wajib, enum PAID, SETTLED
echo - idempotency_key: wajib, mencegah pengiriman ganda
) > "%%F14%%\field-validation.md"

(
echo [FR-014 UI MOCKUP - SYNC KELOMPOK HULU]
echo +-------------------------------------------------------+
echo | Ref ID         | Program    | Nominal    | Sync    |
echo | INV-2026-002   | Zakat Maal | Rp 500.000 | PENDING |
echo +-------------------------------------------------------+
echo Idempotency Key: [idem-inv-2026-002____________]
echo [Kirim ke Hulu]   [Lihat Payload Sintetis]
) > "%%F14%%\ui-mockup\wireframe.txt"

(
echo # FR-015: Pencatatan Jejak Audit Rekonsiliasi
echo.
echo **User Story**
echo Sebagai auditor/staf keuangan, saya ingin setiap perubahan status rekonsiliasi dan impor file tercatat di audit log immutable, agar penelusuran selisih dan kepatuhan selalu siap.
echo.
echo **Acceptance Criteria**
echo - Given status transaksi atau file settlement berubah, When proses selesai, Then tersimpan actor_id, timestamp, nilai lama/baru, dan file_hash.
echo - Given file_hash yang sama diunggah ulang, When dicek, Then ditolak/ditandai DUPLICATE_FILE dan tercatat di log.
) > "%%F15%%\user-story.md"

(
echo # Field Validation - FR-015
echo.
echo - audit_id: wajib, UUID/ID unik log
echo - file_hash: wajib untuk impor batch, SHA-256 64 hex
echo - external_tx_id: wajib, referensi transaksi eksternal
echo - old_status / new_status: wajib, transisi status valid
echo - actor_id & timestamp: wajib, ISO-8601
) > "%%F15%%\field-validation.md"

(
echo [FR-015 UI MOCKUP - AUDIT TRAIL REKONSILIASI]
echo +-------------------------------------------------------+
echo | Waktu            | Actor   | Ref/Hash   | Transisi |
echo | 2026-12-22 21:00 | fin_01  | sha256..9a | ->IMP   |
echo +-------------------------------------------------------+
echo Filter: [Semua Status v]  [Export CSV Sintetis]
) > "%%F15%%\ui-mockup\wireframe.txt"
