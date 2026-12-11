-- Wortarten-Villa: Tabelle für die Klassen-Funktion
-- In Supabase: SQL Editor → New query → alles einfügen → Run.
-- Danach: Authentication → Sign In / Providers → „Allow anonymous sign-ins“ einschalten.

create table if not exists public.villas (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  name       text not null check (char_length(name) between 1 and 20),
  class_code text not null check (char_length(class_code) between 1 and 30),
  money      integer not null default 0,
  data       jsonb not null default '{}'::jsonb check (pg_column_size(data) < 30000),
  updated_at timestamptz not null default now()
);

create index if not exists villas_class_idx on public.villas (class_code);

alter table public.villas enable row level security;

-- Alle angemeldeten Spieler (auch anonyme) dürfen Villen ansehen
create policy "Villen ansehen" on public.villas
  for select to authenticated using (true);

-- Jeder darf nur seine eigene Villa anlegen, ändern und löschen
create policy "Eigene Villa anlegen" on public.villas
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Eigene Villa ändern" on public.villas
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Eigene Villa löschen" on public.villas
  for delete to authenticated using (auth.uid() = user_id);
