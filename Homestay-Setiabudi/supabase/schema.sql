create table if not exists public.rooms (
  id text primary key,
  name text not null unique,
  slug text not null unique,
  nightly_price_idr integer not null check (nightly_price_idr > 0),
  capacity_min smallint not null check (capacity_min > 0),
  capacity_max smallint not null check (capacity_max >= capacity_min),
  detail_page text not null,
  images text[] not null default '{}',
  amenities text[] not null default '{}',
  display_order smallint not null unique,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

insert into public.rooms (
  id, name, slug, nightly_price_idr, capacity_min, capacity_max,
  detail_page, images, amenities, display_order
) values
  ('deluxe', 'Kamar Deluxe', 'deluxe', 300000, 2, 3, 'kamar-duluxe.html',
   array['img/room/duluxe2.jpeg', 'img/room/duluxe1.jpeg', 'img/room/duluxe.jpeg', 'img/room/duluxe3.jpeg'],
   array['Kamar mandi pribadi', 'AC', 'Wi-Fi', 'Water heater', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 1),
  ('superior', 'Kamar Superior', 'superior', 300000, 2, 3, 'kamar-superior.html',
   array['img/room/superior1.jpg', 'img/room/superior2.jpg'],
   array['Kamar mandi pribadi', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 2),
  ('melati', 'Kamar Melati', 'melati', 200000, 2, 2, 'kamar-melati.html',
   array['img/room/melati.jpeg', 'img/room/melati1.jpg', 'img/room/melati2.jpg', 'img/room/melati3.jpg'],
   array['Kamar mandi bersama', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 3),
  ('anggrek', 'Kamar Anggrek', 'anggrek', 250000, 2, 2, 'kamar-anggrek.html',
   array['img/room/anggrek.jpeg', 'img/room/anggrek1.jpeg', 'img/room/anggrek2.jpeg', 'img/room/anggrek3.jpeg'],
   array['Kamar mandi pribadi', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 4),
  ('lavender', 'Kamar Lavender', 'lavender', 250000, 2, 3, 'kamar-lavender.html',
   array['img/room/lavender.jpeg', 'img/room/lavender2.jpeg', 'img/room/lavender1.jpeg'],
   array['Kamar mandi bersama', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 5),
  ('alpukat', 'Kamar Alpukat', 'alpukat', 1500000, 6, 8, 'kamar-alpukat.html',
   array['img/room/alpukat.jpg', 'img/room/alpukat1.jpg', 'img/room/alpukat2.jpg', 'img/room/alpukat3.jpg'],
   array['2 kamar mandi pribadi', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 6),
  ('jeruk', 'Kamar Jeruk', 'jeruk', 1000000, 6, 6, 'kamar-jeruk.html',
   array['img/room/jeruk.jpeg', 'img/room/jeruk1.jpg', 'img/room/jeruk2.jpg'],
   array['2 kamar mandi pribadi', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 7),
  ('anggur', 'Kamar Anggur', 'anggur', 1500000, 6, 8, 'kamar-anggur.html',
   array['img/room/anggur.jpg', 'img/room/anggur1.jpg', 'img/room/anggur2.jpg'],
   array['2 kamar mandi pribadi', 'AC', 'Wi-Fi', 'Ruang tamu bersama', 'Ruang makan bersama', 'Tempat parkir'], 8)
on conflict (id) do update set
  name = excluded.name,
  slug = excluded.slug,
  nightly_price_idr = excluded.nightly_price_idr,
  capacity_min = excluded.capacity_min,
  capacity_max = excluded.capacity_max,
  detail_page = excluded.detail_page,
  images = excluded.images,
  amenities = excluded.amenities,
  display_order = excluded.display_order;

create table if not exists public.booking_requests (
  id uuid primary key default gen_random_uuid(),
  room_id text not null references public.rooms(id) on update cascade on delete restrict,
  guest_name text not null check (char_length(btrim(guest_name)) between 2 and 100),
  guest_email text not null check (
    char_length(guest_email) <= 254
    and guest_email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
  ),
  guest_phone text not null check (guest_phone ~ '^\+?[0-9]{8,15}$'),
  check_in date not null,
  check_out date not null,
  guest_count smallint not null check (guest_count between 1 and 8),
  notes text not null default '' check (char_length(notes) <= 500),
  status text not null default 'pending' check (
    status in ('pending', 'confirmed', 'rejected', 'completed')
  ),
  created_at timestamptz not null default now(),
  check (check_out > check_in)
);

create index if not exists booking_requests_room_dates_idx
  on public.booking_requests (room_id, check_in, check_out);

create index if not exists booking_requests_created_at_idx
  on public.booking_requests (created_at desc);

create or replace function public.validate_booking_guest_count()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  min_guests smallint;
  max_guests smallint;
begin
  if new.check_in < current_date then
    raise exception 'Tanggal check-in tidak boleh sebelum hari ini.';
  end if;

  select capacity_min, capacity_max
    into min_guests, max_guests
    from public.rooms
   where id = new.room_id and is_active;

  if not found then
    raise exception 'Kamar tidak ditemukan atau sedang tidak aktif.';
  end if;

  if new.guest_count < min_guests or new.guest_count > max_guests then
    raise exception 'Jumlah tamu di luar kapasitas kamar.';
  end if;

  return new;
end;
$$;

drop trigger if exists booking_requests_validate_guest_count
  on public.booking_requests;
create trigger booking_requests_validate_guest_count
before insert on public.booking_requests
for each row execute function public.validate_booking_guest_count();

alter table public.rooms enable row level security;
alter table public.booking_requests enable row level security;

revoke all on table public.rooms from public, anon, authenticated;
grant select on table public.rooms to anon, authenticated;
drop policy if exists "Public can read active rooms" on public.rooms;
create policy "Public can read active rooms"
  on public.rooms for select
  to anon, authenticated
  using (is_active);

revoke all on table public.booking_requests from public, anon, authenticated;
grant insert (
  room_id, guest_name, guest_email, guest_phone,
  check_in, check_out, guest_count, notes
) on public.booking_requests to anon;
drop policy if exists "Visitors can submit booking requests" on public.booking_requests;
create policy "Visitors can submit booking requests"
  on public.booking_requests for insert
  to anon
  with check (status = 'pending');

revoke all on function public.validate_booking_guest_count() from public, anon, authenticated;
