-- Public congratulations for Employee of the Month (Adi Harbi Abuzaid)
create table if not exists public.employee_month_comments (
  id uuid primary key default gen_random_uuid(),
  display_name text not null check (char_length(trim(display_name)) between 2 and 80),
  message text not null check (char_length(trim(message)) between 2 and 500),
  created_at timestamptz not null default now()
);
create index if not exists employee_month_comments_created_at_idx
  on public.employee_month_comments (created_at desc);
alter table public.employee_month_comments enable row level security;
drop policy if exists employee_month_comments_public_read on public.employee_month_comments;
drop policy if exists employee_month_comments_public_insert on public.employee_month_comments;
create policy employee_month_comments_public_read
  on public.employee_month_comments for select to anon, authenticated using (true);
create policy employee_month_comments_public_insert
  on public.employee_month_comments for insert to anon, authenticated with check (
    char_length(trim(display_name)) between 2 and 80
    and char_length(trim(message)) between 2 and 500
  );
grant select, insert on public.employee_month_comments to anon, authenticated;
