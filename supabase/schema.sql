-- Ders Defteri — Supabase kurulumu
-- Supabase panelinde: SQL Editor → New query → bu dosyanın tamamını yapıştır → Run

create table if not exists public.defter (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.defter enable row level security;

-- Herkes yalnızca kendi defterini görebilir ve değiştirebilir.
drop policy if exists "defter_select_own" on public.defter;
drop policy if exists "defter_insert_own" on public.defter;
drop policy if exists "defter_update_own" on public.defter;

create policy "defter_select_own" on public.defter
  for select to authenticated using (auth.uid() = user_id);

create policy "defter_insert_own" on public.defter
  for insert to authenticated with check (auth.uid() = user_id);

create policy "defter_update_own" on public.defter
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Giriş yapmamış kimse (anon) tabloya erişemez.
revoke all on public.defter from anon;
grant select, insert, update on public.defter to authenticated;
