create table if not exists public.goal_forge_state (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.goal_forge_state enable row level security;

revoke all on table public.goal_forge_state from anon;
grant usage on schema public to authenticated;
grant select, insert, update, delete on table public.goal_forge_state to authenticated;

drop policy if exists "Users can read their own Goal Forge state" on public.goal_forge_state;
create policy "Users can read their own Goal Forge state"
on public.goal_forge_state for select
to authenticated
using ((select auth.uid()) = owner_id);

drop policy if exists "Users can create their own Goal Forge state" on public.goal_forge_state;
create policy "Users can create their own Goal Forge state"
on public.goal_forge_state for insert
to authenticated
with check ((select auth.uid()) = owner_id);

drop policy if exists "Users can update their own Goal Forge state" on public.goal_forge_state;
create policy "Users can update their own Goal Forge state"
on public.goal_forge_state for update
to authenticated
using ((select auth.uid()) = owner_id)
with check ((select auth.uid()) = owner_id);

drop policy if exists "Users can delete their own Goal Forge state" on public.goal_forge_state;
create policy "Users can delete their own Goal Forge state"
on public.goal_forge_state for delete
to authenticated
using ((select auth.uid()) = owner_id);

do $$
begin
  alter publication supabase_realtime add table public.goal_forge_state;
exception
  when duplicate_object then null;
end $$;
