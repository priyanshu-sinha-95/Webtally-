-- WebTally V3 initial cloud schema (PostgreSQL / Supabase)
-- Run only after reviewing and configuring Row Level Security for your deployment.
create extension if not exists pgcrypto;
create table if not exists businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  currency text not null default 'INR',
  created_at timestamptz not null default now()
);
create table if not exists business_members (
  business_id uuid not null references businesses(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'owner' check (role in ('owner','admin','staff','viewer')),
  primary key (business_id,user_id)
);
create table if not exists contacts (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  name text not null, kind text not null check(kind in ('customer','supplier','both')),
  phone text, opening_balance numeric(14,2) not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  name text not null, sku text, unit text not null default 'pcs',
  stock numeric(14,3) not null default 0 check(stock >= 0),
  cost numeric(14,2) not null default 0 check(cost >= 0),
  price numeric(14,2) not null default 0 check(price >= 0),
  reorder_level numeric(14,3) not null default 0,
  updated_at timestamptz not null default now()
);
create table if not exists sales (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  contact_id uuid references contacts(id),
  invoice_number text not null,
  sale_date date not null default current_date,
  subtotal numeric(14,2) not null default 0,
  discount numeric(14,2) not null default 0,
  total numeric(14,2) not null check(total >= 0),
  status text not null default 'posted' check(status in ('draft','posted','void')),
  created_at timestamptz not null default now(),
  unique(business_id,invoice_number)
);
create table if not exists sale_items (
  id uuid primary key default gen_random_uuid(),
  sale_id uuid not null references sales(id) on delete cascade,
  product_id uuid references products(id),
  description text not null,
  quantity numeric(14,3) not null check(quantity > 0),
  unit_price numeric(14,2) not null check(unit_price >= 0),
  unit_cost numeric(14,2) not null default 0,
  line_total numeric(14,2) not null
);
create table if not exists payments (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  sale_id uuid references sales(id),
  contact_id uuid references contacts(id),
  amount numeric(14,2) not null check(amount > 0),
  method text not null default 'cash',
  paid_at timestamptz not null default now(),
  note text
);
create table if not exists journal_entries (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  entry_date date not null default current_date,
  memo text not null,
  source_type text, source_id uuid,
  posted_at timestamptz not null default now()
);
create table if not exists accounts (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  code text not null, name text not null,
  type text not null check(type in ('asset','liability','equity','income','expense')),
  unique(business_id,code)
);
create table if not exists journal_lines (
  id uuid primary key default gen_random_uuid(),
  journal_entry_id uuid not null references journal_entries(id) on delete cascade,
  account_id uuid not null references accounts(id),
  debit numeric(14,2) not null default 0 check(debit >= 0),
  credit numeric(14,2) not null default 0 check(credit >= 0),
  check ((debit > 0 and credit = 0) or (credit > 0 and debit = 0))
);
create table if not exists stock_movements (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references businesses(id) on delete cascade,
  product_id uuid not null references products(id),
  quantity_delta numeric(14,3) not null,
  reason text not null,
  source_type text, source_id uuid,
  created_at timestamptz not null default now()
);
-- RLS policies are intentionally not enabled here: production policies must
-- check business membership on every table, not merely user ownership.
-- Do not expose a Supabase service-role key in browser code.
