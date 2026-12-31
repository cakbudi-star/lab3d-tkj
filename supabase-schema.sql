-- Jalankan SEKALI di Supabase akun baru:
-- SQL Editor > New query > paste semua > Run

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_name text not null,
  score int not null check (score >= 0 and score <= 100),
  created_at timestamptz not null default now()
);

create table if not exists public.certificates (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  code text not null unique,
  full_name text not null,
  score int not null check (score >= 70 and score <= 100),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;
alter table public.certificates enable row level security;

drop policy if exists "scores insert own" on public.scores;
create policy "scores insert own" on public.scores
for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "scores select own" on public.scores;
create policy "scores select own" on public.scores
for select to authenticated using (auth.uid() = user_id);

drop policy if exists "certificates insert own" on public.certificates;
create policy "certificates insert own" on public.certificates
for insert to authenticated with check (auth.uid() = user_id);

-- Sertifikat boleh diverifikasi siapa saja berdasarkan kode.
drop policy if exists "certificates verify public" on public.certificates;
create policy "certificates verify public" on public.certificates
for select to anon, authenticated using (true);
