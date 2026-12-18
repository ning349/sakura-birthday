create table if not exists public.story_slides (
  audience text not null default 'lover'
    constraint story_slides_audience_check check (audience in ('friend', 'lover')),
  index integer not null check (index >= 0 and index < 30),
  text text not null default '',
  media_path text,
  media_type text,
  media_name text,
  constraint story_slides_pkey primary key (audience, index)
);

alter table public.story_slides
  add column if not exists audience text not null default 'lover'
    constraint story_slides_audience_check check (audience in ('friend', 'lover'));

alter table public.story_slides
  drop constraint if exists story_slides_pkey;
alter table public.story_slides
  add constraint story_slides_pkey primary key (audience, index);

alter table public.story_slides enable row level security;

grant select on public.story_slides to anon, authenticated;
grant insert, update, delete on public.story_slides to authenticated;

drop policy if exists "Anyone can view story slides" on public.story_slides;
create policy "Anyone can view story slides"
  on public.story_slides for select
  to anon, authenticated
  using (true);

drop policy if exists "Owner can insert story slides" on public.story_slides;
create policy "Owner can insert story slides"
  on public.story_slides for insert
  to authenticated
  with check (auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid);

drop policy if exists "Owner can update story slides" on public.story_slides;
create policy "Owner can update story slides"
  on public.story_slides for update
  to authenticated
  using (auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid)
  with check (auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid);

drop policy if exists "Owner can delete story slides" on public.story_slides;
create policy "Owner can delete story slides"
  on public.story_slides for delete
  to authenticated
  using (auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid);

insert into storage.buckets (id, name, public, file_size_limit)
values ('story-media', 'story-media', true, 52428800)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit;

drop policy if exists "Anyone can view story media" on storage.objects;
create policy "Anyone can view story media"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'story-media');

drop policy if exists "Owner can upload story media" on storage.objects;
create policy "Owner can upload story media"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'story-media'
    and auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid
  );

drop policy if exists "Owner can update story media" on storage.objects;
create policy "Owner can update story media"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'story-media'
    and auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid
  )
  with check (
    bucket_id = 'story-media'
    and auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid
  );

drop policy if exists "Owner can delete story media" on storage.objects;
create policy "Owner can delete story media"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'story-media'
    and auth.uid() = '4fd664ec-2858-4fea-9fd0-71b24e88a67e'::uuid
  );
