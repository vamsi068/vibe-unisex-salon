-- ============================================================================
-- VIBE UNISEX FAMILY SALOON — SUPABASE POSTGRESQL SCHEMA, RLS & SEED DATA
-- ============================================================================
-- Run this entire script ONCE in your Supabase Dashboard -> SQL Editor -> Run.
-- Project REST API: https://uqsiiyswydlqckoyzcik.supabase.co/rest/v1/
-- ============================================================================

begin;

-- ----------------------------------------------------------------------------
-- 1. SALON SETTINGS (Single-row global configuration & page copy)
-- ----------------------------------------------------------------------------
create table if not exists public.salon_settings (
  id bigint generated always as identity primary key,
  slug text not null unique default 'primary',
  brand_name text not null,
  brand_subtitle text not null,
  tagline text not null,
  footer_tagline text not null,
  phone_primary text not null,
  phone_secondary text not null,
  whatsapp_number text not null,
  email text not null,
  address_line1 text not null,
  address_line2 text not null,
  map_road_label text not null,
  google_maps_url text not null,
  latitude numeric(9,6) not null default 16.499134,
  longitude numeric(9,6) not null default 80.669616,
  opening_days text not null,
  opening_hours_start text not null,
  opening_hours_end text not null,
  opening_hours_display text not null,
  opening_hours_short text not null,
  rating numeric(2,1) not null check (rating >= 0 and rating <= 5),
  rating_label text not null,
  clients_count_label text not null,
  established_year integer not null check (established_year >= 1900),
  instagram_handle text not null,
  instagram_url text not null,
  facebook_url text not null,
  youtube_url text not null,
  home_hero_eyebrow text not null,
  home_hero_desc text not null,
  services_hero_desc text not null,
  gallery_hero_desc text not null,
  about_hero_desc text not null,
  contact_hero_desc text not null,
  why_choose_home_desc text not null,
  story_paragraphs text[] not null default '{}',
  story_highlights text[] not null default '{}',
  offer_strip_headline text not null,
  offer_strip_accent text not null,
  offer_strip_subtext text not null,
  hero_image_url text not null,
  services_hero_image_url text not null,
  about_hero_image_url text not null,
  about_story_image_1 text not null,
  about_story_image_2 text not null,
  gallery_hero_image_1 text not null,
  gallery_hero_image_2 text not null,
  contact_hero_image_url text not null,
  walkin_card_image_url text not null,
  copyright_text text not null,
  updated_at timestamptz not null default now()
);

-- ----------------------------------------------------------------------------
-- 2. SALON STATS (5000+ Happy Clients, 10+ Expert Stylists, etc.)
-- ----------------------------------------------------------------------------
create table if not exists public.salon_stats (
  id bigint generated always as identity primary key,
  slug text not null unique,
  value text not null,
  label text not null,
  short_label text not null,
  icon_key text not null,
  show_star boolean not null default false,
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_salon_stats_order
  on public.salon_stats (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 3. SALON FEATURES (Why Choose Us cards on Home & About)
-- ----------------------------------------------------------------------------
create table if not exists public.salon_features (
  id bigint generated always as identity primary key,
  slug text not null unique,
  section text not null check (section in ('why_choose_home', 'why_choose_about', 'services_trust')),
  title text not null,
  subtitle text not null,
  icon_key text not null,
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_salon_features_section_order
  on public.salon_features (section, display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 4. OFFERS (Grand Offers bar on Home)
-- ----------------------------------------------------------------------------
create table if not exists public.offers (
  id bigint generated always as identity primary key,
  slug text not null unique,
  title text not null,
  subtitle text not null,
  icon_key text not null,
  discount_percent integer check (discount_percent is null or (discount_percent >= 0 and discount_percent <= 100)),
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_offers_order
  on public.offers (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 5. SERVICE CATEGORIES (Men, Women, Hair, Skin, Bridal)
-- ----------------------------------------------------------------------------
create table if not exists public.service_categories (
  id bigint generated always as identity primary key,
  slug text not null unique,
  name text not null,
  icon_key text not null,
  display_order integer not null default 0,
  is_active boolean not null default true
);

create index if not exists idx_service_categories_order
  on public.service_categories (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 6. SERVICES (Powers Home cards, Services page grid, Booking dropdown, Footer)
-- ----------------------------------------------------------------------------
create table if not exists public.services (
  id bigint generated always as identity primary key,
  slug text not null unique,
  name text not null,
  home_name text,
  short_description text not null,
  home_description text,
  price numeric(10,2) not null check (price >= 0),
  home_price numeric(10,2) check (home_price is null or home_price >= 0),
  price_suffix text not null default 'onwards',
  image_url text not null,
  icon_key text not null,
  categories text[] not null default '{}',
  is_featured_home boolean not null default false,
  home_order integer not null default 99,
  show_on_services_grid boolean not null default true,
  is_most_loved boolean not null default false,
  badge_text text,
  show_image_icon boolean not null default false,
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_services_display_order
  on public.services (display_order)
  where is_active = true;

create index if not exists idx_services_featured_home
  on public.services (home_order)
  where is_active = true and is_featured_home = true;

create index if not exists idx_services_categories_gin
  on public.services using gin (categories);

-- ----------------------------------------------------------------------------
-- 7. GALLERY CATEGORIES (Salon, Haircuts, Makeover, Bridal)
-- ----------------------------------------------------------------------------
create table if not exists public.gallery_categories (
  id bigint generated always as identity primary key,
  slug text not null unique,
  name text not null,
  icon_key text not null,
  display_order integer not null default 0,
  is_active boolean not null default true
);

create index if not exists idx_gallery_categories_order
  on public.gallery_categories (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 8. GALLERY ITEMS (Home strip + Gallery 4x2 grid + Lightbox)
-- ----------------------------------------------------------------------------
create table if not exists public.gallery_items (
  id bigint generated always as identity primary key,
  slug text not null unique,
  title text not null,
  category_slug text not null references public.gallery_categories(slug) on update cascade,
  category_label text not null,
  image_url text not null,
  description text not null default '',
  show_on_home boolean not null default false,
  home_order integer not null default 99,
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_gallery_items_category
  on public.gallery_items (category_slug, display_order)
  where is_active = true;

create index if not exists idx_gallery_items_home
  on public.gallery_items (home_order)
  where is_active = true and show_on_home = true;

-- ----------------------------------------------------------------------------
-- 9. INSTAGRAM POSTS (Gallery "Follow Us on Instagram" 5-card row)
-- ----------------------------------------------------------------------------
create table if not exists public.instagram_posts (
  id bigint generated always as identity primary key,
  slug text not null unique,
  image_url text not null,
  caption text not null default '',
  post_url text not null,
  media_type text not null default 'image' check (media_type in ('image', 'reel', 'carousel')),
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_instagram_posts_order
  on public.instagram_posts (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 10. STYLISTS (About "Our Expert Stylists" 4-card grid)
-- ----------------------------------------------------------------------------
create table if not exists public.stylists (
  id bigint generated always as identity primary key,
  slug text not null unique,
  name text not null,
  role text not null,
  specialty_icon text not null default 'scissors',
  image_url text not null default '',
  instagram_url text not null,
  experience_years integer not null default 5 check (experience_years >= 0),
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_stylists_order
  on public.stylists (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 11. TESTIMONIALS (Home review carousel + Contact happy clients avatars)
-- ----------------------------------------------------------------------------
create table if not exists public.testimonials (
  id bigint generated always as identity primary key,
  slug text not null unique,
  client_name text not null,
  client_role text not null,
  quote text not null,
  rating integer not null default 5 check (rating >= 1 and rating <= 5),
  avatar_url text not null,
  display_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_testimonials_order
  on public.testimonials (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 12. TIME SLOTS (Booking form time dropdown)
-- ----------------------------------------------------------------------------
create table if not exists public.time_slots (
  id bigint generated always as identity primary key,
  slot_label text not null unique,
  display_order integer not null default 0,
  is_active boolean not null default true
);

create index if not exists idx_time_slots_order
  on public.time_slots (display_order)
  where is_active = true;

-- ----------------------------------------------------------------------------
-- 13. APPOINTMENTS (Live booking submissions from Home & Contact pages)
-- ----------------------------------------------------------------------------
create table if not exists public.appointments (
  id bigint generated always as identity primary key,
  customer_name text not null check (char_length(trim(customer_name)) >= 2),
  phone_number text not null check (char_length(trim(phone_number)) >= 7),
  service_id bigint references public.services(id) on delete set null,
  service_name text not null,
  preferred_date date not null,
  preferred_time text not null,
  notes text default '',
  booking_source text not null default 'contact_page' check (booking_source in ('home_page', 'contact_page', 'services_page')),
  status text not null default 'pending' check (status in ('pending', 'confirmed', 'completed', 'cancelled')),
  created_at timestamptz not null default now()
);

create index if not exists idx_appointments_service_id
  on public.appointments (service_id);

create index if not exists idx_appointments_date_status
  on public.appointments (preferred_date, status);

-- ============================================================================
-- ROW LEVEL SECURITY (RLS) & LEAST-PRIVILEGE GRANTS
-- ============================================================================

grant usage on schema public to anon, authenticated;

-- Public read-only catalog & content tables
grant select on
  public.salon_settings,
  public.salon_stats,
  public.salon_features,
  public.offers,
  public.service_categories,
  public.services,
  public.gallery_categories,
  public.gallery_items,
  public.instagram_posts,
  public.stylists,
  public.testimonials,
  public.time_slots
to anon, authenticated;

-- Appointments: INSERT-only for public visitors (no SELECT so customer PII is protected)
grant insert on public.appointments to anon, authenticated;
grant usage on sequence public.appointments_id_seq to anon, authenticated;

-- Enable RLS on every table in public schema
alter table public.salon_settings enable row level security;
alter table public.salon_stats enable row level security;
alter table public.salon_features enable row level security;
alter table public.offers enable row level security;
alter table public.service_categories enable row level security;
alter table public.services enable row level security;
alter table public.gallery_categories enable row level security;
alter table public.gallery_items enable row level security;
alter table public.instagram_posts enable row level security;
alter table public.stylists enable row level security;
alter table public.testimonials enable row level security;
alter table public.time_slots enable row level security;
alter table public.appointments enable row level security;

-- Public read policies (TO anon, authenticated)
drop policy if exists "Public read salon_settings" on public.salon_settings;
create policy "Public read salon_settings" on public.salon_settings
  for select to anon, authenticated using (true);

drop policy if exists "Public read salon_stats" on public.salon_stats;
create policy "Public read salon_stats" on public.salon_stats
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read salon_features" on public.salon_features;
create policy "Public read salon_features" on public.salon_features
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read offers" on public.offers;
create policy "Public read offers" on public.offers
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read service_categories" on public.service_categories;
create policy "Public read service_categories" on public.service_categories
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read services" on public.services;
create policy "Public read services" on public.services
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read gallery_categories" on public.gallery_categories;
create policy "Public read gallery_categories" on public.gallery_categories
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read gallery_items" on public.gallery_items;
create policy "Public read gallery_items" on public.gallery_items
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read instagram_posts" on public.instagram_posts;
create policy "Public read instagram_posts" on public.instagram_posts
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read stylists" on public.stylists;
create policy "Public read stylists" on public.stylists
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read testimonials" on public.testimonials;
create policy "Public read testimonials" on public.testimonials
  for select to anon, authenticated using (is_active = true);

drop policy if exists "Public read time_slots" on public.time_slots;
create policy "Public read time_slots" on public.time_slots
  for select to anon, authenticated using (is_active = true);

-- Appointments: public visitors can create bookings only (cannot read others' bookings)
drop policy if exists "Public create appointments" on public.appointments;
create policy "Public create appointments" on public.appointments
  for insert to anon, authenticated
  with check (status = 'pending');

-- ============================================================================
-- SEED DATA (Idempotent — safe to re-run without duplicates)
-- ============================================================================

-- 1. Salon Settings
insert into public.salon_settings (
  slug,
  brand_name,
  brand_subtitle,
  tagline,
  footer_tagline,
  phone_primary,
  phone_secondary,
  whatsapp_number,
  email,
  address_line1,
  address_line2,
  map_road_label,
  google_maps_url,
  latitude,
  longitude,
  opening_days,
  opening_hours_start,
  opening_hours_end,
  opening_hours_display,
  opening_hours_short,
  rating,
  rating_label,
  clients_count_label,
  established_year,
  instagram_handle,
  instagram_url,
  facebook_url,
  youtube_url,
  home_hero_eyebrow,
  home_hero_desc,
  services_hero_desc,
  gallery_hero_desc,
  about_hero_desc,
  contact_hero_desc,
  why_choose_home_desc,
  story_paragraphs,
  story_highlights,
  offer_strip_headline,
  offer_strip_accent,
  offer_strip_subtext,
  hero_image_url,
  services_hero_image_url,
  about_hero_image_url,
  about_story_image_1,
  about_story_image_2,
  gallery_hero_image_1,
  gallery_hero_image_2,
  contact_hero_image_url,
  walkin_card_image_url,
  copyright_text
) values (
  'primary',
  'VIBE',
  'UNISEX FAMILY SALOON',
  'Look Good. Feel Great. Be You.',
  'Look Good. Feel Vibe. Your trusted destination for complete family salon services.',
  '8282824677',
  '9010664445',
  '918282824677',
  'vibeunisexsaloon@gmail.com',
  'VIBE Unisex Family Salon',
  'a-21-3, Door no :- 59, High School Rd, Patamata, Auto Nagar, Vijayawada, Andhra Pradesh 520007',
  'High School Rd, Patamata',
  'https://maps.app.goo.gl/eJ1bonrMkMqu81b97',
  16.499134,
  80.669616,
  'Monday – Sunday',
  '10:00 AM',
  '9:00 PM',
  'Open All Days: 10 AM – 9 PM',
  'Mon – Sun : 10 AM – 9 PM',
  4.9,
  'Rated by our happy clients',
  '5000+',
  2020,
  '@vibe.unisexfamilysaloon',
  'https://instagram.com/vibe.unisexfamilysaloon',
  'https://facebook.com',
  'https://youtube.com',
  'WELCOME TO VIBE',
  'Premium Hair, Skin & Style services for Men, Women & Kids — in a space designed to make you look and feel your best.',
  'Premium grooming, styling & care for men, women and brides — crafted with luxury, delivered with love.',
  'Step inside VIBE — where style, luxury and care come together in every detail.',
  'Welcome to VIBE Unisex Family Saloon — your destination for premium hair, beauty and grooming services for the entire family. We believe looking good should feel just as good.',
  'Ready for a fresh look? Book your slot in seconds and experience luxury grooming at VIBE.',
  'At VIBE, we blend expert craftsmanship, premium products and a relaxing luxury experience — so every visit leaves you confident and refreshed.',
  array[
    'VIBE was founded with a simple vision — to create a salon where everyone, from kids to adults, feels welcome, relaxed and confident.',
    'What started as a passion for styling has grown into a trusted family saloon known for quality, hygiene and personalised care.',
    'From trendy haircuts and global colour to bridal makeovers, skincare and grooming, our team blends creativity with the latest techniques and premium products to deliver results you will love, every single time.'
  ],
  array[
    'Trendy & Classic Styles for All Ages',
    'Clean, Comfortable & Hygienic Space'
  ],
  'Walk in dull, walk out',
  'stunning.',
  'Flat 20% OFF on your first visit — T&C apply.',
  'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=1400&q=85',
  'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?auto=format&fit=crop&w=1400&q=85',
  'https://images.unsplash.com/photo-1633681926022-84c23e8cb2d6?auto=format&fit=crop&w=1400&q=85',
  'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=1200&q=85',
  'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=900&q=85',
  'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=1200&q=85',
  'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?auto=format&fit=crop&w=900&q=85',
  'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=1600&q=85',
  'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?auto=format&fit=crop&w=800&q=85',
  '© 2025 VIBE Unisex Family Salon. All Rights Reserved.'
)
on conflict (slug) do update set
  brand_name = excluded.brand_name,
  brand_subtitle = excluded.brand_subtitle,
  phone_primary = excluded.phone_primary,
  phone_secondary = excluded.phone_secondary,
  whatsapp_number = excluded.whatsapp_number,
  email = excluded.email,
  address_line1 = excluded.address_line1,
  address_line2 = excluded.address_line2,
  map_road_label = excluded.map_road_label,
  google_maps_url = excluded.google_maps_url,
  latitude = excluded.latitude,
  longitude = excluded.longitude,
  updated_at = now();

-- 2. Salon Stats
insert into public.salon_stats (slug, value, label, short_label, icon_key, show_star, display_order) values
  ('happy-clients', '5000+', 'Happy Clients', 'Happy Clients', 'groups', false, 1),
  ('expert-stylists', '10+', 'Expert Stylists', 'Expert Stylists', 'scissors', false, 2),
  ('services-offered', '15+', 'Services Offered', 'Services', 'spa', false, 3),
  ('google-rating', '4.9', 'Google Rating', 'Google Rating', 'star', true, 4)
on conflict (slug) do update set
  value = excluded.value,
  label = excluded.label,
  short_label = excluded.short_label,
  display_order = excluded.display_order;

-- 3. Salon Features
insert into public.salon_features (slug, section, title, subtitle, icon_key, display_order) values
  -- Home Why Choose Us (2x2 checklist)
  ('home-expert-stylists', 'why_choose_home', 'Expert Stylists', 'Trained professionals', 'scissors', 1),
  ('home-premium-products', 'why_choose_home', 'Premium Products', 'Salon-grade brands', 'diamond', 2),
  ('home-hygienic', 'why_choose_home', 'Hygienic & Sanitized', 'Clean tools, fresh towels', 'shield', 3),
  ('home-family-friendly', 'why_choose_home', 'Family Friendly', 'Services for all ages', 'family', 4),
  -- About "The VIBE Difference" (4 cards)
  ('about-expert-stylists', 'why_choose_about', 'Expert Stylists', 'Highly skilled and experienced stylists for men, women and kids.', 'scissors', 1),
  ('about-premium-products', 'why_choose_about', 'Premium Products', 'We use only trusted, salon-grade and skin-friendly brands.', 'diamond', 2),
  ('about-hygienic', 'why_choose_about', '100% Hygienic', 'Sanitised tools, clean spaces and strict hygiene at every step.', 'shield', 3),
  ('about-family-friendly', 'why_choose_about', 'Family Friendly', 'A warm, welcoming space designed for the whole family.', 'family', 4),
  -- Services bottom trust badges
  ('srv-premium', 'services_trust', 'Premium Products', 'Salon-grade brands', 'check', 1),
  ('srv-hygienic', 'services_trust', 'Hygienic & Sanitized Tools', 'Strict hygiene standards', 'check', 2),
  ('srv-stylists', 'services_trust', 'Expert Stylists', 'Trained professionals', 'check', 3)
on conflict (slug) do update set
  title = excluded.title,
  subtitle = excluded.subtitle,
  display_order = excluded.display_order;

-- 4. Offers (Home Grand Offers Strip)
insert into public.offers (slug, title, subtitle, icon_key, discount_percent, display_order) values
  ('grand-offers', 'GRAND OFFERS', 'Flat 20% OFF on First Visit', 'gift', 20, 1),
  ('haircut-offer', 'HAIRCUT', 'Starting ₹199', 'scissors', null, 2),
  ('facial-offer', 'FACIAL & CLEANUP', 'Glow Packages', 'sparkle', null, 3),
  ('bridal-offer', 'BRIDAL', 'Complete Looks', 'heart', null, 4)
on conflict (slug) do update set
  title = excluded.title,
  subtitle = excluded.subtitle,
  display_order = excluded.display_order;

-- 5. Service Categories
insert into public.service_categories (slug, name, icon_key, display_order) values
  ('men', 'Men', 'men', 1),
  ('women', 'Women', 'women', 2),
  ('hair', 'Hair', 'scissors', 3),
  ('skin', 'Skin', 'lotus', 4),
  ('bridal', 'Bridal', 'crown', 5)
on conflict (slug) do update set
  name = excluded.name,
  display_order = excluded.display_order;

-- 6. Services Catalog
insert into public.services (
  slug, name, home_name, short_description, home_description,
  price, home_price, price_suffix, image_url, icon_key,
  categories, is_featured_home, home_order, show_on_services_grid,
  is_most_loved, badge_text, show_image_icon, display_order
) values
  (
    'haircut',
    'Haircut',
    'Haircut',
    'Trendy cuts for men & women by expert stylists.',
    'Stylish cuts for Men, Women & Kids',
    299, 199, 'onwards',
    'https://images.unsplash.com/photo-1599351431202-1e0f0137899a?auto=format&fit=crop&w=900&q=85',
    'scissors',
    array['men', 'women', 'hair'],
    true, 1, true, false, null, true, 1
  ),
  (
    'beard-trim',
    'Beard Trim',
    'Beard Styling',
    'Clean, sharp & perfectly shaped finish.',
    'Sharp beard trim, shape & finish',
    149, 99, 'onwards',
    'https://images.unsplash.com/photo-1621605815971-fbc98d665033?auto=format&fit=crop&w=900&q=85',
    'beard',
    array['men', 'hair'],
    true, 2, true, false, null, true, 2
  ),
  (
    'hair-colour',
    'Hair Colour',
    'Hair Colour',
    'Global colour, highlights & balayage shades.',
    'Global colour, highlights & balayage',
    999, 999, 'onwards',
    'https://images.unsplash.com/photo-1522337094846-8a818192de1f?auto=format&fit=crop&w=900&q=85',
    'brush',
    array['men', 'women', 'hair'],
    false, 6, true, false, null, false, 3
  ),
  (
    'keratin-treatment',
    'Keratin Treatment',
    'Keratin Treatment',
    'Frizz-free, smooth & shiny hair that lasts.',
    'Frizz-free, smooth & shiny hair',
    2999, 2999, 'onwards',
    'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=900&q=85',
    'droplet',
    array['women', 'hair'],
    false, 7, true, false, null, false, 4
  ),
  (
    'facial',
    'Facial',
    'Facial',
    'Glow, hydration & deep cleanse for radiant skin.',
    'Glow, clean-up & skin care',
    999, 499, 'onwards',
    'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=900&q=85',
    'lotus',
    array['men', 'women', 'skin'],
    true, 3, true, false, null, false, 5
  ),
  (
    'cleanup',
    'Cleanup',
    'Cleanup',
    'Instant freshness, tan & blackhead removal.',
    'Instant freshness & tan removal',
    599, 599, 'onwards',
    'https://images.unsplash.com/photo-1512290923902-8a9f81dc236c?auto=format&fit=crop&w=900&q=85',
    'sparkle',
    array['men', 'women', 'skin'],
    false, 8, true, false, null, false, 6
  ),
  (
    'manicure-pedicure',
    'Manicure & Pedicure',
    'Manicure & Pedicure',
    'Relax, groom & pamper hands and feet.',
    'Relax & pamper hands and feet',
    699, 699, 'onwards',
    'https://images.unsplash.com/photo-1519014816548-bf5fe059798b?auto=format&fit=crop&w=900&q=85',
    'spa',
    array['men', 'women', 'skin'],
    false, 9, true, false, null, false, 7
  ),
  (
    'bridal-makeup',
    'Bridal Makeup',
    'Bridal',
    'HD / Airbrush bridal look, hairstyling & draping.',
    'Complete bridal makeover packages',
    9999, 4999, 'onwards',
    'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?auto=format&fit=crop&w=900&q=85',
    'crown',
    array['women', 'bridal'],
    true, 5, true, true, 'MOST LOVED', false, 8
  ),
  (
    'hair-spa',
    'Hair Spa',
    'Hair Spa',
    'Deep nourishment, scalp therapy & natural shine.',
    'Deep nourishment & shine therapy',
    499, 399, 'onwards',
    'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=900&q=85',
    'droplet',
    array['men', 'women', 'hair'],
    true, 4, false, false, null, false, 9
  ),
  (
    'kids-haircut',
    'Kids Haircut',
    'Kids Haircut',
    'Gentle, fun & stylish haircuts for little ones.',
    'Gentle & stylish cuts for kids',
    199, 199, 'onwards',
    'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&w=900&q=85',
    'scissors',
    array['men', 'hair'],
    false, 10, false, false, null, true, 10
  )
on conflict (slug) do update set
  name = excluded.name,
  short_description = excluded.short_description,
  price = excluded.price,
  home_price = excluded.home_price,
  image_url = excluded.image_url,
  categories = excluded.categories,
  display_order = excluded.display_order;

-- 7. Gallery Categories
insert into public.gallery_categories (slug, name, icon_key, display_order) values
  ('salon', 'Salon', 'scissors', 1),
  ('haircuts', 'Haircuts', 'comb', 2),
  ('makeover', 'Makeover', 'sparkle', 3),
  ('bridal', 'Bridal', 'crown', 4)
on conflict (slug) do update set
  name = excluded.name,
  display_order = excluded.display_order;

-- 8. Gallery Items
insert into public.gallery_items (
  slug, title, category_slug, category_label, image_url, description,
  show_on_home, home_order, display_order
) values
  (
    'luxury-salon-interior',
    'Luxury Salon Interior',
    'salon', 'SALON',
    'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=1000&q=85',
    'Signature black marble walls, warm LED-backlit mirrors and ergonomic luxury styling chairs.',
    true, 1, 1
  ),
  (
    'mens-precision-haircut',
    'Men''s Precision Haircut',
    'haircuts', 'HAIRCUTS',
    'https://images.unsplash.com/photo-1599351431202-1e0f0137899a?auto=format&fit=crop&w=1000&q=85',
    'Sharp skin fades, textured crops and bespoke grooming crafted by master barbers.',
    true, 2, 2
  ),
  (
    'womens-hair-styling',
    'Women''s Hair Styling',
    'haircuts', 'HAIRCUTS',
    'https://images.unsplash.com/photo-1522337094846-8a818192de1f?auto=format&fit=crop&w=1000&q=85',
    'Glossy waves, layered cuts and signature blowout styling for every occasion.',
    true, 3, 3
  ),
  (
    'relaxing-facial-ritual',
    'Relaxing Facial Ritual',
    'makeover', 'MAKEOVER',
    'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=1000&q=85',
    'Rejuvenating skin therapy using dermatologically tested salon-grade botanicals.',
    false, 6, 4
  ),
  (
    'bridal-makeover',
    'Bridal Makeover',
    'bridal', 'BRIDAL',
    'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?auto=format&fit=crop&w=1000&q=85',
    'Luminous HD & Airbrush bridal artistry paired with royal hairstyling and draping.',
    true, 5, 5
  ),
  (
    'hair-color-shine',
    'Hair Color & Shine',
    'makeover', 'MAKEOVER',
    'https://images.unsplash.com/photo-1562322140-8baeececf3df?auto=format&fit=crop&w=1000&q=85',
    'Dimensional highlights, seamless balayage and ammonia-free gloss treatments.',
    false, 7, 6
  ),
  (
    'beard-styling-grooming',
    'Beard Styling & Grooming',
    'haircuts', 'HAIRCUTS',
    'https://images.unsplash.com/photo-1621605815971-fbc98d665033?auto=format&fit=crop&w=1000&q=85',
    'Precision line-up, hot-towel finish and nourishing beard conditioning.',
    true, 4, 7
  ),
  (
    'styling-zone',
    'Styling Zone',
    'salon', 'SALON',
    'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?auto=format&fit=crop&w=1000&q=85',
    'Our spacious, spotless main styling lounge built for comfort and family visits.',
    false, 8, 8
  )
on conflict (slug) do update set
  title = excluded.title,
  image_url = excluded.image_url,
  display_order = excluded.display_order;

-- 9. Instagram Posts
insert into public.instagram_posts (slug, image_url, caption, post_url, media_type, display_order) values
  ('ig-1', 'https://images.unsplash.com/photo-1580618672591-eb180b1a973f?auto=format&fit=crop&w=700&q=85', 'Effortless curls & radiant volume at VIBE', 'https://instagram.com/vibe.unisexfamilysaloon', 'image', 1),
  ('ig-2', 'https://images.unsplash.com/photo-1605497788044-5a32c7078486?auto=format&fit=crop&w=700&q=85', 'Fresh razor fade & texture styling', 'https://instagram.com/vibe.unisexfamilysaloon', 'image', 2),
  ('ig-3', 'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=700&q=85', 'Step inside our luxury black & gold lounge', 'https://instagram.com/vibe.unisexfamilysaloon', 'carousel', 3),
  ('ig-4', 'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?auto=format&fit=crop&w=700&q=85', 'Timeless bridal glamour by Team VIBE', 'https://instagram.com/vibe.unisexfamilysaloon', 'reel', 4),
  ('ig-5', 'https://images.unsplash.com/photo-1519699047748-de8e457a634e?auto=format&fit=crop&w=700&q=85', 'Silky keratin blowout finish', 'https://instagram.com/vibe.unisexfamilysaloon', 'image', 5)
on conflict (slug) do update set
  image_url = excluded.image_url,
  display_order = excluded.display_order;

-- 10. Stylists (images intentionally blank so you can add your real team photos later)
insert into public.stylists (slug, name, role, specialty_icon, image_url, instagram_url, experience_years, display_order) values
  ('rahul-sharma', 'Rahul Sharma', 'Founder & Master Stylist', 'scissors', '', 'https://instagram.com/vibe.unisexfamilysaloon', 10, 1),
  ('priya-verma', 'Priya Verma', 'Senior Hair Stylist', 'scissors', '', 'https://instagram.com/vibe.unisexfamilysaloon', 8, 2),
  ('aman-khan', 'Aman Khan', 'Hair Colour Expert', 'scissors', '', 'https://instagram.com/vibe.unisexfamilysaloon', 7, 3),
  ('sneha-patil', 'Sneha Patil', 'Beauty & Skin Specialist', 'brush', '', 'https://instagram.com/vibe.unisexfamilysaloon', 6, 4)
on conflict (slug) do update set
  name = excluded.name,
  role = excluded.role,
  image_url = excluded.image_url,
  display_order = excluded.display_order;

-- 11. Testimonials
insert into public.testimonials (slug, client_name, client_role, quote, rating, avatar_url, display_order) values
  (
    'review-rahul',
    'Rahul Sharma',
    'Regular Client',
    'Best salon experience in the area! Staff is professional, ambience is premium and the haircut was exactly what I wanted. Highly recommended for families.',
    5,
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=250&q=85',
    1
  ),
  (
    'review-ananya',
    'Ananya Mehta',
    'Bridal Client',
    'Team VIBE made my wedding day truly unforgettable. My HD bridal makeup stayed flawless all night and the hairstyling was pure perfection.',
    5,
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=250&q=85',
    2
  ),
  (
    'review-vikram',
    'Vikram Nair',
    'Monthly Member',
    'Spotless hygiene, warm hospitality and luxury black-and-gold interiors. My whole family comes here for haircuts, beard trims and facials.',
    5,
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=250&q=85',
    3
  ),
  (
    'review-pooja',
    'Pooja Deshmukh',
    'Hair Care Client',
    'Got my keratin treatment and global colour done by Aman and Priya — my hair has never looked healthier or shinier. Worth every rupee!',
    5,
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=250&q=85',
    4
  )
on conflict (slug) do update set
  quote = excluded.quote,
  avatar_url = excluded.avatar_url,
  display_order = excluded.display_order;

-- 12. Time Slots
insert into public.time_slots (slot_label, display_order) values
  ('10:00 AM', 1),
  ('11:00 AM', 2),
  ('12:00 PM', 3),
  ('01:00 PM', 4),
  ('02:00 PM', 5),
  ('03:00 PM', 6),
  ('04:00 PM', 7),
  ('05:00 PM', 8),
  ('06:00 PM', 9),
  ('07:00 PM', 10),
  ('08:00 PM', 11)
on conflict (slot_label) do update set
  display_order = excluded.display_order;

commit;
