-- Run this in Supabase Dashboard -> SQL Editor -> Run to update your live
-- address, phone numbers, Google Maps link, and exact coordinates immediately.

alter table public.salon_settings
  add column if not exists latitude numeric(9,6) not null default 16.499134,
  add column if not exists longitude numeric(9,6) not null default 80.669616;

update public.salon_settings
set
  phone_primary = '8282824677',
  phone_secondary = '9010664445',
  whatsapp_number = '918282824677',
  address_line1 = 'VIBE Unisex Family Salon',
  address_line2 = 'a-21-3, Door no :- 59, High School Rd, Patamata, Auto Nagar, Vijayawada, Andhra Pradesh 520007',
  map_road_label = 'High School Rd, Patamata',
  google_maps_url = 'https://maps.app.goo.gl/eJ1bonrMkMqu81b97',
  latitude = 16.499134,
  longitude = 80.669616,
  updated_at = now()
where slug = 'primary';

-- Keep stylist names/roles/section and leave image_url blank until you add real photos
update public.stylists
set image_url = '';
