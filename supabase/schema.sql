create table if not exists public.listings (
 id text primary key, category text not null check(category in ('barang','kucing')), kind text,
 title text not null, description text, price bigint, location text default 'Cimahi',
 image_url text, source_url text not null unique, published_at timestamptz,
 created_at timestamptz not null default now()
);
create index if not exists listings_cat_date on public.listings(category,published_at desc);
alter table public.listings enable row level security;
drop policy if exists "Public read listings" on public.listings;
create policy "Public read listings" on public.listings for select using(true);
-- Tidak ada izin INSERT/UPDATE untuk anon. Penulisan dilakukan Edge Function via service role.
