# WebTally V3 — architecture starter

A universal, local-first business workspace foundation. This is an implementation starter, not a finished accounting product.

## Run locally
1. Extract the ZIP.
2. Open a terminal in this folder.
3. Run `python -m http.server 8000`.
4. Open `http://localhost:8000`.

IndexedDB and service workers generally require localhost or HTTPS; opening `index.html` directly as a file may not work reliably.

## Included now
- Responsive dashboard and module navigation
- IndexedDB local database
- Product and stock records
- Customer/supplier contact records
- Basic sales and payment balance tracking
- Basic expense entries
- JSON export and restore
- PWA shell caching
- Initial Supabase PostgreSQL schema

## Important implementation boundaries
- Cloud sync and Supabase authentication are not connected yet.
- Sales currently store summary amounts; line-item POS and automatic stock deduction are the next milestone.
- The current accounting screen is a starter summary, not double-entry bookkeeping.
- Tax/GST, statutory reports, permissions and production-grade audit controls are not implemented.
- Do not use this starter as the sole accounting record for a real business.

## Cloud architecture
1. Create a Supabase project.
2. Review `supabase-schema.sql` and add Row Level Security policies for every business-owned table.
3. Configure Supabase Auth and business membership.
4. Add a sync queue: local mutations receive stable IDs and `updated_at` / `deleted_at` timestamps; sync uses idempotent upserts and conflict handling.
5. Never place a service-role key in frontend code. Use only the public anon/publishable key with correct RLS.

## Recommended next milestones
1. POS line items + stock movement ledger + invoice numbering.
2. Chart of accounts + balanced journal posting + payment allocation.
3. Supabase auth + business membership + cloud sync.
4. Reports, role permissions, audit trail and robust backup/restore.
