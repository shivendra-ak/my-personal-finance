-- Money Ledger Supabase schema
-- Run this in the Supabase SQL Editor for a new project.
-- All tables are user-scoped; never disable RLS on these tables.

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  type text not null check (type in ('income', 'expense')),
  amount numeric(14,2) not null check (amount > 0),
  category text not null,
  method text not null,
  note text,
  date date not null,
  recurring_id uuid,
  subcategory text,
  account text,
  created_at timestamptz not null default now()
);

create table if not exists public.budgets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  month text not null check (month ~ '^\d{4}-(0[1-9]|1[0-2])$'),
  category text not null,
  amount numeric(14,2) not null check (amount > 0),
  created_at timestamptz not null default now(),
  unique (user_id, month, category)
);

create table if not exists public.goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  target numeric(14,2) not null check (target > 0),
  saved numeric(14,2) not null default 0 check (saved >= 0),
  deadline date,
  created_at timestamptz not null default now()
);

create table if not exists public.recurring (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  type text not null check (type in ('income', 'expense')),
  amount numeric(14,2) not null check (amount > 0),
  category text not null,
  method text not null,
  note text,
  start date not null,
  freq text not null check (freq in ('daily', 'weekly', 'monthly', 'yearly')),
  last date,
  created_at timestamptz not null default now()
);

create table if not exists public.settings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  currency text not null default 'INR' check (currency in ('INR', 'USD', 'EUR', 'GBP', 'AED')),
  created_at timestamptz not null default now()
);

create index if not exists transactions_user_date_idx
  on public.transactions (user_id, date desc);
create index if not exists budgets_user_month_idx
  on public.budgets (user_id, month);
create index if not exists recurring_user_idx
  on public.recurring (user_id);
create unique index if not exists transactions_recurring_date_uidx
  on public.transactions (user_id, recurring_id, date)
  where recurring_id is not null;

alter table public.transactions enable row level security;
alter table public.budgets enable row level security;
alter table public.goals enable row level security;
alter table public.recurring enable row level security;
alter table public.settings enable row level security;

drop policy if exists "Users manage their transactions" on public.transactions;
create policy "Users manage their transactions" on public.transactions
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their budgets" on public.budgets;
create policy "Users manage their budgets" on public.budgets
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their goals" on public.goals;
create policy "Users manage their goals" on public.goals
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their recurring entries" on public.recurring;
create policy "Users manage their recurring entries" on public.recurring
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their settings" on public.settings;
create policy "Users manage their settings" on public.settings
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
