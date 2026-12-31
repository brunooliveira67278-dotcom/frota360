-- Frota 360 | Solicitações públicas de manutenção
-- Execute este script uma única vez no Supabase SQL Editor.

create table if not exists public.maintenance_requests (
  id uuid primary key default gen_random_uuid(),
  leader_name text not null,
  employee_name text not null,
  contact text not null,
  plate text not null,
  vehicle_km bigint not null check (vehicle_km >= 0),
  maintenance_description text not null,
  request_type text not null check (request_type in ('Manutenção comum', 'Sinistro')),
  requested_at timestamptz not null default now(),
  status text not null default 'Recebida',
  forwarded_to text,
  forwarded_at timestamptz,
  decision_notes text,
  previous_vehicle_status text,
  previous_maintenance_description text,
  previous_workshop_reason text,
  created_at timestamptz not null default now()
);

create index if not exists maintenance_requests_requested_at_idx
  on public.maintenance_requests (requested_at desc);
create index if not exists maintenance_requests_plate_idx
  on public.maintenance_requests (upper(regexp_replace(plate, '[^A-Za-z0-9]', '', 'g')));

alter table public.maintenance_requests enable row level security;

drop policy if exists "Public can submit maintenance requests" on public.maintenance_requests;
create policy "Public can submit maintenance requests"
  on public.maintenance_requests
  for insert
  to anon, authenticated
  with check (status = 'Recebida');

drop policy if exists "Admins can read maintenance requests" on public.maintenance_requests;
create policy "Admins can read maintenance requests"
  on public.maintenance_requests
  for select
  to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role = 'admin'
    )
  );

drop policy if exists "Admins can update maintenance requests" on public.maintenance_requests;
create policy "Admins can update maintenance requests"
  on public.maintenance_requests
  for update
  to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role = 'admin'
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role = 'admin'
    )
  );

grant insert on public.maintenance_requests to anon, authenticated;
grant select, update on public.maintenance_requests to authenticated;

-- Compatibilidade caso a tabela já tenha sido criada antes desta atualização.
alter table public.maintenance_requests add column if not exists previous_vehicle_status text;
alter table public.maintenance_requests add column if not exists previous_maintenance_description text;
alter table public.maintenance_requests add column if not exists previous_workshop_reason text;

-- Permitir que somente administradores autenticados excluam chamados.
drop policy if exists "Admins can delete maintenance requests" on public.maintenance_requests;
create policy "Admins can delete maintenance requests"
  on public.maintenance_requests
  for delete
  to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role = 'admin'
    )
  );

grant delete on public.maintenance_requests to authenticated;
