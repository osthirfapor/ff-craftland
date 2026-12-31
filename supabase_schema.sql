-- Run once in Supabase Dashboard > SQL Editor.
-- Account passwords are sensitive: keep this table private and do not add
-- anon/authenticated policies. The server uses the service-role key only.
create table if not exists public.craftland_accounts (
    uid text primary key,
    account_data jsonb not null,
    updated_at timestamptz not null default now()
);

alter table public.craftland_accounts enable row level security;
