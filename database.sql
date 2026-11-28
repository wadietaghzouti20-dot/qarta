-- QARTA production schema for Supabase (PostgreSQL)
-- Run this entire file in Supabase Dashboard > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.restaurants (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 name text not null check (char_length(name) between 2 and 80),
 description text default '',
 category text default 'RESTAURANT',
 slug text not null unique check (slug ~ '^[a-z0-9-]{3,60}$'),
 created_at timestamptz not null default now()
);
create table if not exists public.menu_items (
 id uuid primary key default gen_random_uuid(),
 restaurant_id uuid not null references public.restaurants(id) on delete cascade,
 name text not null check (char_length(name) between 1 and 100),
 description text default '',
 price numeric(12,2) not null check (price >= 0),
 category text not null default 'Other',
 image_url text default '',
 active boolean not null default true,
 sort_order integer not null default 0,
 created_at timestamptz not null default now()
);
create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(),
 restaurant_id uuid not null references public.restaurants(id) on delete cascade,
 customer_name text not null,
 phone text not null,
 order_type text not null check (order_type in ('Dine in','Takeaway','Delivery')),
 table_number text default '',
 notes text default '',
 items jsonb not null,
 total numeric(12,2) not null check (total >= 0),
 status text not null default 'new' check (status in ('new','accepted','preparing','ready','completed','cancelled')),
 created_at timestamptz not null default now()
);
create index if not exists menu_items_restaurant_idx on public.menu_items(restaurant_id,active,sort_order);
create index if not exists orders_restaurant_created_idx on public.orders(restaurant_id,created_at desc);
alter table public.restaurants enable row level security;
alter table public.menu_items enable row level security;
alter table public.orders enable row level security;
drop policy if exists "Public can view restaurants" on public.restaurants;
create policy "Public can view restaurants" on public.restaurants for select using (true);
drop policy if exists "Owners create restaurants" on public.restaurants;
create policy "Owners create restaurants" on public.restaurants for insert to authenticated with check (owner_id = auth.uid());
drop policy if exists "Owners update restaurants" on public.restaurants;
create policy "Owners update restaurants" on public.restaurants for update to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());
drop policy if exists "Owners delete restaurants" on public.restaurants;
create policy "Owners delete restaurants" on public.restaurants for delete to authenticated using (owner_id = auth.uid());
drop policy if exists "Public can view active menu items" on public.menu_items;
create policy "Public can view active menu items" on public.menu_items for select using (active = true or exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
drop policy if exists "Owners insert menu items" on public.menu_items;
create policy "Owners insert menu items" on public.menu_items for insert to authenticated with check (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
drop policy if exists "Owners update menu items" on public.menu_items;
create policy "Owners update menu items" on public.menu_items for update to authenticated using (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid())) with check (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
drop policy if exists "Owners delete menu items" on public.menu_items;
create policy "Owners delete menu items" on public.menu_items for delete to authenticated using (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
drop policy if exists "Customers can place orders" on public.orders;
create policy "Customers can place orders" on public.orders for insert to anon,authenticated with check (exists(select 1 from public.restaurants r where r.id=restaurant_id));
drop policy if exists "Owners view orders" on public.orders;
create policy "Owners view orders" on public.orders for select to authenticated using (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
drop policy if exists "Owners update orders" on public.orders;
create policy "Owners update orders" on public.orders for update to authenticated using (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid())) with check (exists(select 1 from public.restaurants r where r.id=restaurant_id and r.owner_id=auth.uid()));
grant usage on schema public to anon, authenticated;
grant select on public.restaurants, public.menu_items to anon, authenticated;
grant insert, update, delete on public.restaurants to authenticated;
grant insert, update, delete on public.menu_items to authenticated;
grant insert on public.orders to anon, authenticated;
grant select, update on public.orders to authenticated;
