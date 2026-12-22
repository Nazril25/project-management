# Field Validation - FR-013

- reference_id: wajib, string unik 8-64 karakter
- payment_status: wajib, enum PENDING, MATCHED, MISMATCH, DUPLICATE
- channel: wajib, enum WHATSAPP, BANK_TRANSFER, QRIS, VA
- proof_hash: wajib untuk rekonsiliasi manual, SHA-256 hex
- actor_id: wajib, ID staf yang memverifikasi
