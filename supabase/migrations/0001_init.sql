create table if not exists public.watches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  facility_id text not null,
  campsite_id text,
  start_date date not null,
  end_date date not null,
  flex_days int default 0,
  party_size int not null default 1,
  status text not null default 'active',
  frequency_seconds int not null default 60,
  last_state_hash text,
  next_check_at timestamptz default now(),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists public.availability_snapshots (
  id bigserial primary key,
  watch_id uuid not null references public.watches(id) on delete cascade,
  target_date date not null,
  status text not null,
  checked_at timestamptz not null default now(),
  raw jsonb
);

create table if not exists public.notifications (
  id bigserial primary key,
  watch_id uuid not null references public.watches(id) on delete cascade,
  sent_at timestamptz not null default now(),
  channel text not null,
  dedupe_key text not null,
  batch_size int default 1,
  status text not null default 'sent'
);

create table if not exists public.availability_cache_monthly (
  facility_id text not null,
  month_start date not null,
  state_hash text,
  payload jsonb,
  updated_at timestamptz not null default now(),
  primary key (facility_id, month_start)
);

-- Helpful indexes
create index if not exists idx_watches_user on public.watches(user_id);
create index if not exists idx_watches_next_check on public.watches(next_check_at);
create index if not exists idx_snapshots_watch on public.availability_snapshots(watch_id);