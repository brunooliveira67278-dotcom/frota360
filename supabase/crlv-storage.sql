-- Frota 360: CRLVs privados
-- Execute este arquivo no SQL Editor do projeto Supabase antes de cadastrar os documentos.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('crlv-veiculos', 'crlv-veiculos', false, 20971520, array['application/pdf'])
on conflict (id) do update
set public = false,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

create table if not exists public.crlv_documents (
  plate text not null,
  document_year integer not null default 2026,
  storage_path text not null unique,
  original_filename text,
  uploaded_at timestamptz not null default now(),
  primary key (plate, document_year)
);

alter table public.crlv_documents enable row level security;

grant select on public.crlv_documents to authenticated;

drop policy if exists "Authenticated users can read CRLV metadata" on public.crlv_documents;
create policy "Authenticated users can read CRLV metadata"
on public.crlv_documents
for select
to authenticated
using (true);

drop policy if exists "Authenticated users can read private CRLV files" on storage.objects;
create policy "Authenticated users can read private CRLV files"
on storage.objects
for select
to authenticated
using (bucket_id = 'crlv-veiculos');

-- Não são criadas permissões públicas nem de upload pelo site.
