-- Histórico completo de alterações dos veículos
-- Execute este arquivo no Supabase SQL Editor antes de usar o histórico detalhado.
create table if not exists public.vehicle_change_history (
  id uuid primary key default gen_random_uuid(),
  vehicle_id uuid null references public.vehicles(id) on delete set null,
  plate text not null,
  event_type text not null,
  previous_data jsonb,
  new_data jsonb,
  reason text,
  changed_by uuid null references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);

create index if not exists vehicle_change_history_plate_created_idx
  on public.vehicle_change_history (upper(regexp_replace(plate, '[^A-Za-z0-9]', '', 'g')), created_at desc);

create index if not exists vehicle_change_history_vehicle_created_idx
  on public.vehicle_change_history (vehicle_id, created_at desc);

alter table public.vehicle_change_history enable row level security;

drop policy if exists "Admins can read vehicle change history" on public.vehicle_change_history;
create policy "Admins can read vehicle change history"
  on public.vehicle_change_history for select to authenticated
  using (exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'admin'));

drop policy if exists "Admins can insert vehicle change history" on public.vehicle_change_history;
create policy "Admins can insert vehicle change history"
  on public.vehicle_change_history for insert to authenticated
  with check (exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'admin'));
