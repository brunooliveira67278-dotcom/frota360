-- Frota: motivo individual por ocorrência nos históricos de Base e Oficina.
-- Execute uma única vez no Supabase SQL Editor.
alter table public.vehicle_base_events
  add column if not exists reason text;

alter table public.vehicle_status_events
  add column if not exists reason text;

comment on column public.vehicle_base_events.reason is
  'Motivo registrado na entrada da ocorrência na base.';

comment on column public.vehicle_status_events.reason is
  'Motivo/serviço registrado na entrada da ocorrência na oficina.';
