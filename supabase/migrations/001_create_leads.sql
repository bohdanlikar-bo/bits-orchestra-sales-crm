create extension if not exists pgcrypto;
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  company text not null,
  contact text not null default '',
  email text not null default '',
  source text not null default 'Інше',
  service text not null default 'Розробка',
  amount numeric(12,2) not null default 0,
  owner text not null default 'Bohdan Likar',
  stage text not null default 'Новий' check (stage in ('Новий','Кваліфікація','Переговори','Пропозицію надіслано','Виграно','Втрачено')),
  next_step text not null default '',
  next_step_date date,
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.leads enable row level security;
-- Prototype table: access is limited to authenticated users. Add team membership policies before production use.
create policy "Authenticated users can read leads" on public.leads for select to authenticated using (true);
create policy "Authenticated users can add leads" on public.leads for insert to authenticated with check (true);
create policy "Authenticated users can update leads" on public.leads for update to authenticated using (true) with check (true);
