-- PixelPath user accounts and progress storage.
-- Run this script in Supabase SQL Editor.

create table if not exists public.user_progress (
  user_id uuid primary key references auth.users (id) on delete cascade,
  completed_games text[] not null default '{}'::text[],
  updated_at timestamptz not null default now()
);

alter table public.user_progress enable row level security;

drop policy if exists "Users can read their own progress" on public.user_progress;
create policy "Users can read their own progress"
  on public.user_progress
  for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert their own progress" on public.user_progress;
create policy "Users can insert their own progress"
  on public.user_progress
  for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own progress" on public.user_progress;
create policy "Users can update their own progress"
  on public.user_progress
  for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update on public.user_progress to authenticated;

-- Atomically merge progress instead of replacing it.
-- This prevents one browser session from accidentally overwriting progress
-- added in another session or device.
create or replace function public.merge_user_progress(new_completed_games text[])
returns text[]
language plpgsql
security invoker
set search_path = public, pg_temp
as $$
declare
  merged_games text[];
begin
  if auth.uid() is null then
    raise exception 'Authentication required';
  end if;

  insert into public.user_progress as existing_progress (
    user_id,
    completed_games,
    updated_at
  )
  values (
    auth.uid(),
    coalesce(new_completed_games, '{}'::text[]),
    now()
  )
  on conflict (user_id) do update
  set
    completed_games = (
      select coalesce(array_agg(distinct game_id order by game_id), '{}'::text[])
      from unnest(
        coalesce(existing_progress.completed_games, '{}'::text[]) ||
        coalesce(excluded.completed_games, '{}'::text[])
      ) as merged(game_id)
    ),
    updated_at = now()
  returning completed_games into merged_games;

  return merged_games;
end;
$$;

revoke all on function public.merge_user_progress(text[]) from public;
revoke all on function public.merge_user_progress(text[]) from anon;
grant execute on function public.merge_user_progress(text[]) to authenticated;
