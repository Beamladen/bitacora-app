-- ============================================================
-- BITÁCORA DE DISEÑO · ACUARIO LOMAS
-- Ejecuta esto en: Supabase → SQL Editor → New Query → RUN
-- ============================================================

create table if not exists actividades (
  id            uuid primary key default gen_random_uuid(),
  email_usuario text not null,
  nombre_usuario text not null,
  clave         text not null,
  titulo        text not null,
  marca         text,
  rubro         text,
  subrubro      text,
  fecha         date not null,
  estado        text default 'en_proceso',
  descripcion   text,
  created_at    timestamptz default now()
);

create table if not exists subtareas (
  id           uuid primary key default gen_random_uuid(),
  actividad_id uuid references actividades(id) on delete cascade,
  titulo       text not null,
  fecha        date not null,
  estado       text default 'en_proceso',
  descripcion  text,
  created_at   timestamptz default now()
);

create table if not exists configuracion (
  id    uuid primary key default gen_random_uuid(),
  tipo  text not null,
  valor text not null,
  padre text
);

-- Datos iniciales
insert into configuracion (tipo, valor, padre) values
  ('RUBRO','Empaques',null),
  ('SUBRUBRO','Cajas','Empaques'),('SUBRUBRO','Bolsas','Empaques'),
  ('SUBRUBRO','Bultos','Empaques'),('SUBRUBRO','Blister','Empaques'),
  ('SUBRUBRO','Respaldos','Empaques'),
  ('RUBRO','Publicidad',null),
  ('SUBRUBRO','Carteles','Publicidad'),('SUBRUBRO','Flyers','Publicidad'),
  ('SUBRUBRO','Banners','Publicidad'),('SUBRUBRO','Redes Sociales','Publicidad'),
  ('SUBRUBRO','Showcase','Publicidad'),('SUBRUBRO','Boletín','Publicidad'),
  ('SUBRUBRO','Catálogo','Publicidad'),('SUBRUBRO','Calendario','Publicidad'),
  ('SUBRUBRO','Lonas','Publicidad'),('SUBRUBRO','Fotografía','Publicidad'),
  ('RUBRO','Etiquetas',null),
  ('RUBRO','Creación de Imágenes con IA',null),
  ('RUBRO','Videos',null),
  ('RUBRO','Logotipos',null),
  ('RUBRO','Conceptualización y Creatividad',null),
  ('RUBRO','Manipulación y Edición de Imágenes',null),
  ('MARCA','LOMAS',null),('MARCA','FANCY PETS',null),
  ('MARCA','REDKITE',null),('MARCA','PERFECT SENSE',null),
  ('MARCA','REPTILIA',null),('MARCA','MEDICAL SOLUTIONS',null),
  ('MARCA','NATURANCE',null);

-- Seguridad: cada quien ve solo lo suyo, Jesse ve todo
alter table actividades  enable row level security;
alter table subtareas    enable row level security;
alter table configuracion enable row level security;

create policy "ver actividades"   on actividades for select using (auth.email() = email_usuario or auth.email() = 'jrmos@acuariolomas.com.mx');
create policy "insertar actividad" on actividades for insert with check (auth.email() = email_usuario);
create policy "actualizar actividad" on actividades for update using (auth.email() = email_usuario);
create policy "borrar actividad"  on actividades for delete using (auth.email() = email_usuario);

create policy "ver subtareas" on subtareas for all using (
  exists (select 1 from actividades a where a.id = subtareas.actividad_id
    and (a.email_usuario = auth.email() or auth.email() = 'jrmos@acuariolomas.com.mx'))
);

create policy "ver config"      on configuracion for select using (true);
create policy "modificar config" on configuracion for all using (auth.email() = 'jrmos@acuariolomas.com.mx');
