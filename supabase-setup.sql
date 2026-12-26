-- Run this entire script in Supabase: SQL Editor > New query > Run
create extension if not exists pgcrypto;

create table if not exists public.tasks (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 90),
  task_date date not null,
  start_time time not null,
  end_time time not null,
  category text not null default 'Focus',
  completed boolean not null default false,
  created_at timestamptz not null default now(),
  constraint valid_task_time check (end_time > start_time)
);

alter table public.tasks enable row level security;

create policy "Users can read their own tasks"
on public.tasks for select to authenticated
using (auth.uid() = user_id);

create policy "Users can insert their own tasks"
on public.tasks for insert to authenticated
with check (auth.uid() = user_id);

create policy "Users can update their own tasks"
on public.tasks for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users can delete their own tasks"
on public.tasks for delete to authenticated
using (auth.uid() = user_id);

create index if not exists tasks_user_date_idx on public.tasks(user_id, task_date);
