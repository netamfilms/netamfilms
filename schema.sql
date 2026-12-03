create table clients(id uuid primary key default gen_random_uuid(),client_code text unique not null default ('NF'||floor(random()*900000+100000)::int),name text not null,mobile text,event_name text,event_date date,gallery_token uuid not null default gen_random_uuid(),created_at timestamptz default now());
create table bookings(id uuid primary key default gen_random_uuid(),name text not null,mobile text not null,event_date date not null,location text,event_type text,services text[],message text,status text not null default 'Pending' check(status in('Pending','Confirmed','Completed','Cancelled')),created_at timestamptz default now());
create table photos(id uuid primary key default gen_random_uuid(),client_id uuid references clients on delete cascade,folder text default 'Wedding',path text not null,url text not null,kind text default 'photo',created_at timestamptz default now());
alter table clients enable row level security;alter table bookings enable row level security;alter table photos enable row level security;
create policy "admin all" on clients for all to authenticated using(true) with check(true);
create policy "admin all" on photos for all to authenticated using(true) with check(true);
create policy "admin all" on bookings for all to authenticated using(true) with check(true);
create policy "public book" on bookings for insert to anon with check(status='Pending');
create function get_gallery(t uuid) returns json language sql security definer set search_path=public as $$
select json_build_object('client',json_build_object('name',c.name,'event_name',c.event_name,'event_date',c.event_date),
'photos',coalesce((select json_agg(p order by p.created_at) from photos p where p.client_id=c.id),'[]'::json)) from clients c where c.gallery_token=t $$;
grant execute on function get_gallery(uuid) to anon;
insert into storage.buckets(id,name,public) values('gallery','gallery',true) on conflict do nothing;
create policy "admin upload" on storage.objects for all to authenticated using(bucket_id='gallery') with check(bucket_id='gallery');
