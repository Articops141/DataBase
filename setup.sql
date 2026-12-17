-- Замените you@example.com на свою почту
insert into storage.buckets (id, name, public)
values ('files', 'files', false)
on conflict (id) do nothing;

drop policy if exists "only me" on storage.objects;
create policy "only me" on storage.objects
for all to authenticated
using (bucket_id = 'files' and auth.jwt()->>'email' = 'you@example.com')
with check (bucket_id = 'files' and auth.jwt()->>'email' = 'you@example.com');
