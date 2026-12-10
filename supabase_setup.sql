-- WK LOGISTICA: ejecutar en el SQL Editor de un PROYECTO SUPABASE NUEVO.
-- No usar el proyecto de WK CONTROL.
create extension if not exists pgcrypto;

create table if not exists public.wk_logistics_orders (
  id uuid primary key default gen_random_uuid(),
  albaran text,
  client text,
  town text,
  pickup text,
  arrival_store text,
  appointment text,
  pickup_date date,
  delivery_date date,
  delivery_time time,
  weight numeric(10,2),
  volume numeric(10,2),
  status text not null default 'Pendiente'
    check (status in ('Pendiente','En tránsito','Entregado')),
  notes_miv text,
  notes_transport text,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);

alter table public.wk_logistics_orders enable row level security;

-- Espacio compartido de empresa: cualquier usuario autenticado puede consultar
-- y gestionar los pedidos. No publicar la clave service_role en el navegador.
drop policy if exists "logistica_read_authenticated" on public.wk_logistics_orders;
create policy "logistica_read_authenticated"
on public.wk_logistics_orders for select to authenticated using (true);

drop policy if exists "logistica_insert_authenticated" on public.wk_logistics_orders;
create policy "logistica_insert_authenticated"
on public.wk_logistics_orders for insert to authenticated with check (true);

drop policy if exists "logistica_update_authenticated" on public.wk_logistics_orders;
create policy "logistica_update_authenticated"
on public.wk_logistics_orders for update to authenticated using (true) with check (true);

drop policy if exists "logistica_delete_authenticated" on public.wk_logistics_orders;
create policy "logistica_delete_authenticated"
on public.wk_logistics_orders for delete to authenticated using (true);

-- Datos iniciales transcritos de la tabla facilitada.
-- Se insertan solo si la tabla está vacía para evitar duplicados.
insert into public.wk_logistics_orders
(albaran,client,town,pickup,arrival_store,appointment,pickup_date,delivery_date,delivery_time,weight,volume,status)
select * from (values
('WH/OUT/09536','Hector Fina','08394- Sant Vicenç de montakt','Almacén','No','No',null::date,null::date,null::time,155::numeric,2.79::numeric,'Pendiente'),
('WH/OUT/09509','Felicitas Sah','17246- Santa Maria de Aro','Almacén','No','No',null::date,null::date,null::time,253::numeric,3.17::numeric,'Pendiente'),
('WH/OUT/09504','Sandra Membrano','25550- Bossot -LLeida','Almacén','No','No',null::date,null::date,null::time,90::numeric,0.91::numeric,'Pendiente'),
('WH/OUT/09557','Iolanda mármol','08302- Mataró','Almacén','No','No',null::date,null::date,null::time,80::numeric,1.80::numeric,'Pendiente'),
('WH/OUT/09543','Ricardo Bofill','O8019- Monells','Almacén','No','No',null::date,null::date,null::time,690::numeric,14.00::numeric,'Pendiente'),
('WH/OUT/09575','Silvia Casanovas','08970- Sant Joan de Despi','Almacén','No','No',null::date,null::date,null::time,90::numeric,2.14::numeric,'Pendiente'),
('WH/OUT/09576','Joel Mateu batlle','17190- Salt','Almacén','No','No',null::date,null::date,null::time,100::numeric,2.90::numeric,'Pendiente'),
(null,'Irene Garcia','08017- Barcelona','Almacén','Sí','No',null::date,null::date,null::time,null::numeric,null::numeric,'Pendiente'),
('WH/OUT/09469 + TENDA/OUT/00613','Stefanie María Kueper','08860- Castelldefels','Almacén + tienda','No','No',null::date,null::date,null::time,270::numeric,5.95::numeric,'Pendiente'),
('WH/OUT/09511','Xavier Batlle','17529- Vilallobent','Almacén','Sí','Sí',null::date,'2026-12-05'::date,'14:20'::time,54::numeric,0.70::numeric,'Pendiente'),
('WH/OUT/09523','Carlos Puigjaner Vallet','08022- Barcelona','Almacén','Sí','No',null::date,null::date,null::time,80::numeric,1.84::numeric,'Pendiente'),
('WH/OUT/09410','Pol Fañanás','08208- SABADELL','Almacén','Sí','Sí',null::date,'2026-12-04'::date,'10:00'::time,53::numeric,0.49::numeric,'Pendiente'),
('WH/OUT/09611','Ethel Cruells','12500- Vinarós','Almacén','Sí','No',null::date,null::date,null::time,80::numeric,1.66::numeric,'Pendiente')
) as seed(albaran,client,town,pickup,arrival_store,appointment,pickup_date,delivery_date,delivery_time,weight,volume,status)
where not exists (select 1 from public.wk_logistics_orders);
