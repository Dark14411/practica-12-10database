create table if not exists public.tasks (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  description text,
  completed boolean default false,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table public.tasks enable row level security;

drop policy if exists "Tasks are viewable by everyone." on public.tasks;
create policy "Tasks are viewable by everyone."
  on public.tasks for select
  using ( true );

drop policy if exists "Anyone can create tasks." on public.tasks;
create policy "Anyone can create tasks."
  on public.tasks for insert
  with check ( true );

drop policy if exists "Anyone can update tasks." on public.tasks;
create policy "Anyone can update tasks."
  on public.tasks for update
  using ( true );

drop policy if exists "Anyone can delete tasks." on public.tasks;
create policy "Anyone can delete tasks."
  on public.tasks for delete
  using ( true );