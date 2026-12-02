-- 1) Progress
create table if not exists progress (
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null default '{}',
  updated_at timestamptz default now()
);
alter table progress enable row level security;
drop policy if exists "own progress" on progress;
create policy "own progress" on progress for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- 2) Admin (ÓZ EMAIL ińdi jaz!)
create or replace function is_admin() returns boolean
language sql stable as $$
  select coalesce(auth.jwt() ->> 'email', '') = 'SENIN_EMAILIN@gmail.com'
$$;

-- 3) Profiles (premium)
create table if not exists profiles (
  user_id uuid primary key references auth.users on delete cascade,
  email text,
  premium boolean not null default false
);
alter table profiles enable row level security;
drop policy if exists "profile read" on profiles;
create policy "profile read" on profiles for select
  using (auth.uid() = user_id or is_admin());
drop policy if exists "admin update profiles" on profiles;
create policy "admin update profiles" on profiles for update
  using (is_admin()) with check (is_admin());

create or replace function handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into profiles(user_id, email) values (new.id, lower(new.email))
  on conflict do nothing;
  return new;
end $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function handle_new_user();
-- Aldın dizimnen ótken paydalanıwshılar ushın:
insert into profiles(user_id, email)
  select id, lower(email) from auth.users on conflict do nothing;

-- 4) Soraw-juwap (tek Premium soraydı, tek admin juwap beredi)
create table if not exists questions (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users on delete cascade,
  email text,
  lesson_id text not null,
  text text not null check (char_length(text) between 3 and 1000),
  answer text,
  created_at timestamptz default now(),
  answered_at timestamptz
);
alter table questions enable row level security;
drop policy if exists "premium ask" on questions;
create policy "premium ask" on questions for insert
  with check (auth.uid() = user_id and exists (
    select 1 from profiles p where p.user_id = auth.uid() and p.premium));
drop policy if exists "read own or admin" on questions;
create policy "read own or admin" on questions for select
  using (auth.uid() = user_id or is_admin());
drop policy if exists "admin answer" on questions;
create policy "admin answer" on questions for update
  using (is_admin()) with check (is_admin());
