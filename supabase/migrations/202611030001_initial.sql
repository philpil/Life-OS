-- LifeOS public beta: per-user records. Run in a new Supabase project.
create extension if not exists pgcrypto;
create table if not exists public.records (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 module text not null check (module in ('events','tasks','shopping','people','documents','transactions','assets','meals','activities','memories','goals')),
 title text not null check (char_length(title) between 1 and 300),
 data jsonb not null default '{}'::jsonb check (jsonb_typeof(data)='object'),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists records_owner_module_idx on public.records(owner_id,module,created_at desc);
alter table public.records enable row level security;
revoke all on public.records from anon;
grant select,insert,update,delete on public.records to authenticated;
create policy "Users read their own records" on public.records for select to authenticated using ((select auth.uid())=owner_id);
create policy "Users create their own records" on public.records for insert to authenticated with check ((select auth.uid())=owner_id);
create policy "Users update their own records" on public.records for update to authenticated using ((select auth.uid())=owner_id) with check ((select auth.uid())=owner_id);
create policy "Users delete their own records" on public.records for delete to authenticated using ((select auth.uid())=owner_id);
create or replace function public.set_record_updated_at() returns trigger language plpgsql set search_path = '' as $$ begin new.updated_at=now();return new;end $$;
create trigger records_updated_at before update on public.records for each row execute function public.set_record_updated_at();
