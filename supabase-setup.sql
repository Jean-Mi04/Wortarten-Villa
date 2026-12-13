-- Wortarten-Villa: Klassen-Funktion mit Anmelde-Codes
-- (ist im Projekt bereits eingerichtet – diese Datei dient als Dokumentation)

create table public.villa_codes (
  code       text primary key check (code = upper(code) and char_length(code) between 6 and 20),
  name       text not null check (char_length(name) between 1 and 30),
  class_code text not null check (char_length(class_code) between 1 and 30),
  created_at timestamptz not null default now()
);
create table public.villas (
  code       text primary key references public.villa_codes (code) on delete cascade,
  money      integer not null default 0,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.villa_codes enable row level security;
alter table public.villas enable row level security;
-- Zugriff nur über die Funktionen villa_login, villa_save, villa_list (mit gültigem Code).

-- Spalten: code, name, class_code, start_pw (Einmalpasswort), pw_hash (eigenes Passwort, leer = noch keins)
-- Neue Codes anlegen (Beispiel):
-- insert into public.villa_codes (code, name, class_code) values
--   insert into public.villa_codes (code, name, class_code, start_pw) values ('TIGER27', 'Tiger 27', 'wortarten', 'k4m9xa');
--   ('PANDA-1937', 'Mia', '5b');
