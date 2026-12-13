-- Run this once in the Supabase SQL Editor for the memorial site.
-- Visitor submissions and uploaded photos are public to all site visitors.

create table if not exists public.memories (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(btrim(name)) between 1 and 60),
  message text not null check (char_length(btrim(message)) between 1 and 1000),
  created_at timestamptz not null default now()
);

alter table public.memories enable row level security;
grant select, insert on public.memories to anon;

drop policy if exists "Anyone can read memorial memories" on public.memories;
create policy "Anyone can read memorial memories"
  on public.memories for select to anon using (true);

drop policy if exists "Anyone can submit memorial memories" on public.memories;
create policy "Anyone can submit memorial memories"
  on public.memories for insert to anon
  with check (
    char_length(btrim(name)) between 1 and 60
    and char_length(btrim(message)) between 1 and 1000
  );

create table if not exists public.memorial_photos (
  id uuid primary key default gen_random_uuid(),
  object_path text not null,
  created_at timestamptz not null default now()
);

alter table public.memorial_photos enable row level security;
grant select, insert on public.memorial_photos to anon;

drop policy if exists "Anyone can read memorial photo records" on public.memorial_photos;
create policy "Anyone can read memorial photo records"
  on public.memorial_photos for select to anon using (true);

drop policy if exists "Anyone can submit memorial photo records" on public.memorial_photos;
create policy "Anyone can submit memorial photo records"
  on public.memorial_photos for insert to anon
  with check (char_length(object_path) between 1 and 240);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'memorial-photos',
  'memorial-photos',
  true,
  10485760,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Anyone can view memorial photos" on storage.objects;
create policy "Anyone can view memorial photos"
  on storage.objects for select to anon
  using (bucket_id = 'memorial-photos');

drop policy if exists "Anyone can upload memorial photos" on storage.objects;
create policy "Anyone can upload memorial photos"
  on storage.objects for insert to anon
  with check (bucket_id = 'memorial-photos');
