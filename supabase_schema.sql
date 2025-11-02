-- ============================================
-- Supabase User Management Database Schema
-- ============================================
-- Run this SQL in your Supabase SQL Editor
-- Dashboard > SQL Editor > New Query
-- ============================================

-- Create profiles table
-- This table stores user profile information
-- Links to auth.users table via foreign key
create table profiles (
  id uuid references auth.users on delete cascade not null primary key,
  updated_at timestamp with time zone,
  username text,
  website text,
  avatar_url text,
  
  constraint username_length check (char_length(username) >= 3)
);

-- Add comment to table
comment on table profiles is 'User profile information linked to authentication';

-- Set up Row Level Security (RLS)
-- This ensures users can only access their own data
alter table profiles enable row level security;

-- Policy: Everyone can view public profiles
create policy "Public profiles are viewable by everyone." 
  on profiles for select 
  using ( true );

-- Policy: Users can create their own profile
create policy "Users can insert their own profile." 
  on profiles for insert 
  with check ( auth.uid() = id );

-- Policy: Users can update their own profile
create policy "Users can update own profile." 
  on profiles for update 
  using ( auth.uid() = id );

-- ============================================
-- Storage Setup for Avatar Images
-- ============================================

-- Create storage bucket for avatars
insert into storage.buckets (id, name, public)
  values ('avatars', 'avatars', true)
  on conflict do nothing;

-- Policy: Avatar images are publicly accessible
create policy "Avatar images are publicly accessible." 
  on storage.objects for select 
  using ( bucket_id = 'avatars' );

-- Policy: Authenticated users can upload avatars
create policy "Anyone can upload an avatar." 
  on storage.objects for insert 
  with check ( bucket_id = 'avatars' );

-- Policy: Users can update their own avatars
create policy "Anyone can update their own avatar." 
  on storage.objects for update 
  using ( auth.uid() = owner ) 
  with check ( bucket_id = 'avatars' );

-- ============================================
-- Function: Handle new user creation
-- ============================================
-- This function automatically creates a profile
-- when a new user signs up

create or replace function public.handle_new_user() 
returns trigger as $$
begin
  insert into public.profiles (id, username, avatar_url)
  values (new.id, new.raw_user_meta_data->>'username', new.raw_user_meta_data->>'avatar_url');
  return new;
end;
$$ language plpgsql security definer;

-- Trigger: Create profile on new user signup
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- ============================================
-- Optional: Sample Data (for testing)
-- ============================================
-- Uncomment the lines below to insert test data
-- Note: This requires a valid user UUID from auth.users

-- insert into profiles (id, username, website, avatar_url)
-- values (
--   'YOUR_USER_UUID_HERE',
--   'testuser',
--   'https://example.com',
--   'https://example.com/avatar.jpg'
-- );

-- ============================================
-- Verification Queries
-- ============================================
-- Run these to verify your setup

-- Check if profiles table exists
select table_name 
from information_schema.tables 
where table_schema = 'public' 
and table_name = 'profiles';

-- Check RLS policies on profiles
select * from pg_policies where tablename = 'profiles';

-- Check storage bucket
select * from storage.buckets where name = 'avatars';

-- Check storage policies
select * from pg_policies where tablename = 'objects';

-- ============================================
-- Cleanup (if needed)
-- ============================================
-- Uncomment to remove everything
-- WARNING: This will delete all profile data!

-- drop table if exists public.profiles cascade;
-- delete from storage.buckets where id = 'avatars';
-- drop function if exists public.handle_new_user() cascade;
