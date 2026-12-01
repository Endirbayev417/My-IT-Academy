create table progress (
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null default '{}',
  updated_at timestamptz default now()
);
alter table progress enable row level security;
create policy "own progress" on progress for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
