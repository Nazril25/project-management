# FR-013: Rekonsiliasi Manual dan WhatsApp

**User Story**
Sebagai staf keuangan/penghimpunan, saya ingin mencocokkan bukti transfer/mutasi secara manual dan mengirim konfirmasi status via WhatsApp secara terverifikasi, agar rekonsiliasi akurat dan donatur mendapat kabar yang valid.

**Acceptance Criteria**
- Given bukti transfer valid dan belum direkonsiliasi, When staf menandai MATCHED, Then status diperbarui, audit log tercatat, dan notifikasi WhatsApp terkirim sekali.
- Given transaksi sudah berstatus MATCHED atau duplikat, When staf memproses ulang, Then sistem memblokir pencatatan ganda dan menandai DUPLICATE.
