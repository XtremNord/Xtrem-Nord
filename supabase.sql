-- XTREM NORD : à exécuter dans Supabase > SQL Editor
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'member' check (role in ('member','admin')),
  created_at timestamptz not null default now()
);
create table if not exists public.content (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in ('news','event','project','photo')),
  title text not null check (char_length(title) between 1 and 120),
  body text not null check (char_length(body) between 1 and 3000),
  image_url text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  author_id uuid not null references auth.users(id),
  reviewed_by uuid references auth.users(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists(select 1 from public.profiles where id = auth.uid() and role = 'admin'); $$;
alter table public.profiles enable row level security;
alter table public.content enable row level security;
drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile" on public.profiles for select to authenticated using (id = auth.uid() or public.is_admin());
drop policy if exists "Public can read approved content" on public.content;
create policy "Public can read approved content" on public.content for select to anon, authenticated using (status = 'approved' or public.is_admin() or author_id = auth.uid());
drop policy if exists "Members can submit content" on public.content;
create policy "Members can submit content" on public.content for insert to authenticated with check (author_id = auth.uid() and status = 'pending');
drop policy if exists "Admins can update content" on public.content;
create policy "Admins can update content" on public.content for update to authenticated using (public.is_admin()) with check (public.is_admin());
-- Storage bucket for images
insert into storage.buckets (id,name,public) values ('content-images','content-images',true) on conflict (id) do nothing;
drop policy if exists "Public can view content images" on storage.objects;
create policy "Public can view content images" on storage.objects for select to anon, authenticated using (bucket_id = 'content-images');
drop policy if exists "Admins can upload content images" on storage.objects;
create policy "Admins can upload content images" on storage.objects for insert to authenticated with check (bucket_id = 'content-images' and public.is_admin());
drop policy if exists "Admins can delete content images" on storage.objects;
create policy "Admins can delete content images" on storage.objects for delete to authenticated using (bucket_id = 'content-images' and public.is_admin());
-- Après création des comptes dans Authentication > Users, attribuer le rôle admin :
-- insert into public.profiles (id, role) values ('UUID_DU_COMPTE', 'admin');
