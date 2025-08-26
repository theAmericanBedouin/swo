-- Enable RLS
alter table public.watches enable row level security;
alter table public.availability_snapshots enable row level security;
alter table public.notifications enable row level security;

-- Simple policy: users read/write their own watches/snapshots/notifications
create policy "watches_owner" on public.watches
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "snapshots_owner" on public.availability_snapshots
  for all
  using (auth.uid() = (select user_id from public.watches w where w.id = watch_id))
  with check (true);

create policy "notifications_owner" on public.notifications
  for all
  using (auth.uid() = (select user_id from public.watches w where w.id = watch_id))
  with check (true);