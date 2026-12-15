-- Jalankan sekali melalui Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.vehicles (
 id uuid primary key default gen_random_uuid(),
 plate text not null,
 model text not null,
 unit text,
 pic text,
 year text,
 serial text,
 created_at timestamptz not null default now()
);
create unique index if not exists vehicles_plate_unique on public.vehicles (upper(plate));
create table if not exists public.inspections (
 id uuid primary key,
 vehicle_id uuid references public.vehicles(id) on delete set null,
 plate text not null,
 model text not null,
 unit text,
 date date not null,
 result text not null,
 data jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);
alter table public.vehicles enable row level security;
alter table public.inspections enable row level security;
drop policy if exists "auth users manage vehicles" on public.vehicles;
create policy "auth users manage vehicles" on public.vehicles for all to authenticated using (true) with check (true);
drop policy if exists "auth users manage inspections" on public.inspections;
create policy "auth users manage inspections" on public.inspections for all to authenticated using (true) with check (true);
