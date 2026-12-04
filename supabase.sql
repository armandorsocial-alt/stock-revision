create table if not exists public.revisiones_stock (
  id text primary key,
  estado text default '',
  conteo numeric,
  nota text default '',
  por text default '',
  updated_at timestamptz default now()
);
alter table public.revisiones_stock enable row level security;
create policy "leer" on public.revisiones_stock for select to anon using (true);
create policy "insertar" on public.revisiones_stock for insert to anon with check (true);
create policy "actualizar" on public.revisiones_stock for update to anon using (true) with check (true);
