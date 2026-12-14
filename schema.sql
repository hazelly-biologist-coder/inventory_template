create table public.items (
  id uuid not null default gen_random_uuid (),
  name text not null,
  category text not null default '시약'::text,
  manufacturer text null,
  room text not null,
  detail_location text null,
  track_quantity boolean not null default true,
  quantity_mode text not null default 'count'::text,
  quantity integer null default 0,
  min_quantity integer null default 0,
  level_state text null default '충분'::text,
  opened_at date null,
  expires_at date null,
  note text null,
  tags text[] null default '{}'::text[],
  created_at timestamp with time zone null default now(),
  unit text null,
  volume text null,
  constraint items_pkey primary key (id)
) TABLESPACE pg_default;

create table public.locations (
  id uuid not null default gen_random_uuid (),
  room text not null,
  detail text not null,
  constraint locations_pkey primary key (id),
  constraint locations_room_detail_key unique (room, detail)
) TABLESPACE pg_default;

create table public.orders (
  id uuid not null default gen_random_uuid (),
  item_id uuid null,
  ordered_quantity integer not null,
  ordered_at date not null,
  received_at date null,
  created_at timestamp with time zone null default now(),
  ordered_by text null,
  constraint orders_pkey primary key (id),
  constraint orders_item_id_fkey foreign KEY (item_id) references items (id) on delete CASCADE
) TABLESPACE pg_default;

create table public.usage_logs (
  id uuid not null default gen_random_uuid (),
  item_id uuid null,
  user_name text not null,
  used_quantity integer null,
  level_after text null,
  crossed_threshold boolean null default false,
  created_at timestamp with time zone null default now(),
  constraint usage_logs_pkey primary key (id),
  constraint usage_logs_item_id_fkey foreign KEY (item_id) references items (id) on delete CASCADE
) TABLESPACE pg_default;
