-- Run in your own Supabase project's SQL Editor, not GitHub.
create table if not exists public.personal_budget_days (
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  entry_date date not null,
  amount_cents bigint not null check (amount_cents between -100000000000 and 100000000000),
  primary key (user_id, entry_date)
);
alter table public.personal_budget_days enable row level security;
revoke all on public.personal_budget_days from anon, authenticated;
grant select, insert, update on public.personal_budget_days to authenticated;
drop policy if exists budget_read_own on public.personal_budget_days;
create policy budget_read_own on public.personal_budget_days for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists budget_insert_own on public.personal_budget_days;
create policy budget_insert_own on public.personal_budget_days for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists budget_update_own on public.personal_budget_days;
create policy budget_update_own on public.personal_budget_days for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
