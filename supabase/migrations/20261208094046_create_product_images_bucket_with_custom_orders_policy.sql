insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 8388608, array['image/jpeg','image/png','image/webp','image/heic'])
on conflict (id) do update
  set public = excluded.public,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

create policy "public read product images"
on storage.objects for select to anon, authenticated
using (bucket_id = 'product-images');

create policy "anyone can upload custom order images"
on storage.objects for insert to anon, authenticated
with check (bucket_id = 'product-images' and (storage.foldername(name))[1] = 'custom-orders');
