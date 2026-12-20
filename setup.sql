-- Set Defteri · Supabase kurulumu
-- Bu dosyanın TAMAMINI Supabase panelinde SQL Editor'e yapıştır ve Run'a bas. Bir kez yeterli.

-- 1) Tek tablo: tüm kayıtlar burada (kişiler, programlar, setler, öğünler, yiyecekler, dosyalar)
create table if not exists public.items (
  col        text not null check (col in ('people','programs','logs','meals','foods','files')),
  id         text not null check (id ~ '^[A-Za-z0-9_-]{1,64}$'),
  data       jsonb not null check (pg_column_size(data) < 2500000),
  owner      uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);
create index if not exists items_owner_idx on public.items(owner);

-- 2) Güvenlik: satır düzeyinde erişim kuralları (RLS)
alter table public.items enable row level security;
revoke all on public.items from anon;

drop policy if exists items_select on public.items;
drop policy if exists items_insert on public.items;
drop policy if exists items_update on public.items;
drop policy if exists items_delete on public.items;

-- Giriş yapmış grup üyeleri her şeyi okuyabilir (herkes herkesinkini görür)
create policy items_select on public.items for select to authenticated using (true);
-- Herkes sadece kendi adına kayıt ekleyebilir
create policy items_insert on public.items for insert to authenticated with check (owner = (select auth.uid()));
-- Herkes sadece kendi kaydını değiştirebilir; sahipsiz başlangıç kayıtları ilk sahiplenen kişiye geçer
create policy items_update on public.items for update to authenticated
  using (owner = (select auth.uid()) or owner is null) with check (owner = (select auth.uid()));
-- Herkes sadece kendi kaydını silebilir
create policy items_delete on public.items for delete to authenticated using (owner = (select auth.uid()));

-- 3) updated_at'i otomatik güncelle
create or replace function public.items_touch() returns trigger
language plpgsql set search_path = '' as $$ begin new.updated_at = now(); return new; end $$;
drop trigger if exists items_touch on public.items;
create trigger items_touch before update on public.items for each row execute function public.items_touch();

-- 4) Canlı güncelleme (biri set girince diğerlerinin ekranı yenilenir)
do $$ begin
  alter publication supabase_realtime add table public.items;
exception when duplicate_object then null; end $$;

-- 5) Başlangıç verisi: Ahmet, Ege, Eray ve programları (sahipsiz; ilk giren kendi adını seçip sahiplenir)
insert into public.items (col, id, data) values
  ('people', 'ahmet', '{"id":"ahmet","name":"Ahmet","program":"p-ahmet"}'::jsonb),
  ('people', 'ege', '{"id":"ege","name":"Ege","program":"p-ege"}'::jsonb),
  ('people', 'eray', '{"id":"eray","name":"Eray","program":"p-eray"}'::jsonb),
  ('programs', 'p-ahmet', '{"id":"p-ahmet","owner":"ahmet","title":"Guray''s Hypertrophy Max","source":"WhatsApp fotoğrafı","rule":"top-all","days":[{"name":"Pazartesi","wd":1,"ex":[{"name":"Plate Loaded Chest Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Smith Machine Low Incline Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Chest Fly Machine","sets":1,"reps":"6-8","rir":"F","note":""},{"name":"Shoulder Press Machine","sets":2,"reps":"6-8","rir":"1","note":""},{"name":"Lateral Raise","sets":3,"reps":"8-10","rir":"F","note":""},{"name":"Triceps Pushdown","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Overhead Rope Extension","sets":2,"reps":"8-10","rir":"F","note":""}]},{"name":"Salı","wd":2,"ex":[{"name":"Lat Pulldown","sets":2,"reps":"6-8","rir":"1-F","note":""},{"name":"Plate Loaded Wide Grip Row","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Cable Row","sets":1,"reps":"8-10","rir":"F","note":""},{"name":"Incline Dumbbell Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Cable Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Hammer Curl + Reverse Barbell Curl","sets":2,"reps":"8-10","rir":"F","note":"Süperset"}]},{"name":"Çarşamba","wd":3,"ex":[{"name":"Leg Press","sets":2,"reps":"6-8","rir":"1-2","note":""},{"name":"Smith Machine Squat","sets":2,"reps":"6-8","rir":"1-2","note":""},{"name":"Leg Extension","sets":2,"reps":"8-10","rir":"F","note":""},{"name":"Seated Leg Curl","sets":3,"reps":"8-10","rir":"1","note":""}]},{"name":"Cuma","wd":5,"ex":[{"name":"Shoulder Press Machine","sets":2,"reps":"6-8","rir":"1","note":""},{"name":"Lateral Raise","sets":3,"reps":"8-10","rir":"F","note":""},{"name":"Smith Machine Low Incline Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Chest Fly Machine","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Cable Rear Delt Fly","sets":2,"reps":"8-10","rir":"F","note":""},{"name":"Triceps Pushdown","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Overhead Rope Extension","sets":2,"reps":"8-10","rir":"F","note":""}]},{"name":"Cumartesi","wd":6,"ex":[{"name":"Plate Loaded Wide Grip Row","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Lat Pulldown","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Romanian Deadlift","sets":2,"reps":"5-6","rir":"1-2","note":""},{"name":"Cable Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Hammer Curl + Reverse Barbell Curl","sets":2,"reps":"8-10","rir":"F","note":"Süperset"},{"name":"Leg Extension","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Seated Leg Curl","sets":1,"reps":"8-10","rir":"F","note":""}]}],"extras":"2 antrenmanın sonunda: 3x10 Cable Crunch / 3x10 Standing Calf Raise","files":[{"name":"Program","type":"image/jpeg","url":"guray-hypertrophy-max.jpg"}],"log":[{"date":"2026-12-20","text":"Program eklendi","why":""}]}'::jsonb),
  ('programs', 'p-ege', '{"id":"p-ege","owner":"ege","title":"Guray''s Hypertrophy Max","source":"WhatsApp fotoğrafı","rule":"top-all","days":[{"name":"Pazartesi","wd":1,"ex":[{"name":"Plate Loaded Chest Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Smith Machine Low Incline Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Chest Fly Machine","sets":1,"reps":"6-8","rir":"F","note":""},{"name":"Shoulder Press Machine","sets":2,"reps":"6-8","rir":"1","note":""},{"name":"Lateral Raise","sets":3,"reps":"8-10","rir":"F","note":""},{"name":"Triceps Pushdown","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Overhead Rope Extension","sets":2,"reps":"8-10","rir":"F","note":""}]},{"name":"Salı","wd":2,"ex":[{"name":"Lat Pulldown","sets":2,"reps":"6-8","rir":"1-F","note":""},{"name":"Plate Loaded Wide Grip Row","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Cable Row","sets":1,"reps":"8-10","rir":"F","note":""},{"name":"Incline Dumbbell Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Cable Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Hammer Curl + Reverse Barbell Curl","sets":2,"reps":"8-10","rir":"F","note":"Süperset"}]},{"name":"Çarşamba","wd":3,"ex":[{"name":"Leg Press","sets":2,"reps":"6-8","rir":"1-2","note":""},{"name":"Smith Machine Squat","sets":2,"reps":"6-8","rir":"1-2","note":""},{"name":"Leg Extension","sets":2,"reps":"8-10","rir":"F","note":""},{"name":"Seated Leg Curl","sets":3,"reps":"8-10","rir":"1","note":""}]},{"name":"Cuma","wd":5,"ex":[{"name":"Shoulder Press Machine","sets":2,"reps":"6-8","rir":"1","note":""},{"name":"Lateral Raise","sets":3,"reps":"8-10","rir":"F","note":""},{"name":"Smith Machine Low Incline Press","sets":2,"reps":"5-6","rir":"1","note":""},{"name":"Chest Fly Machine","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Cable Rear Delt Fly","sets":2,"reps":"8-10","rir":"F","note":""},{"name":"Triceps Pushdown","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Overhead Rope Extension","sets":2,"reps":"8-10","rir":"F","note":""}]},{"name":"Cumartesi","wd":6,"ex":[{"name":"Plate Loaded Wide Grip Row","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Lat Pulldown","sets":3,"reps":"6-8","rir":"1-F","note":""},{"name":"Romanian Deadlift","sets":2,"reps":"5-6","rir":"1-2","note":""},{"name":"Cable Curl","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Hammer Curl + Reverse Barbell Curl","sets":2,"reps":"8-10","rir":"F","note":"Süperset"},{"name":"Leg Extension","sets":2,"reps":"6-8","rir":"F","note":""},{"name":"Seated Leg Curl","sets":1,"reps":"8-10","rir":"F","note":""}]}],"extras":"2 antrenmanın sonunda: 3x10 Cable Crunch / 3x10 Standing Calf Raise","files":[{"name":"Program","type":"image/jpeg","url":"guray-hypertrophy-max.jpg"}],"log":[{"date":"2026-12-20","text":"Program eklendi","why":""}]}'::jsonb),
  ('programs', 'p-eray', '{"id":"p-eray","owner":"eray","title":"3 Day Full Body Mass Gain","source":"PDF · Peter Khatcherian","rule":"first-over-top","days":[{"name":"Gün 1 · Tam vücut (itiş)","ex":[{"name":"Flat Bench Press","sets":3,"reps":"6-8","rir":"1-2","note":"+2 ısınma seti"},{"name":"Standing Overhead Press","sets":3,"reps":"4-6","rir":"1-2","note":"+2 ısınma seti"},{"name":"Skull Crusher","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"},{"name":"Pull-up","sets":3,"reps":"AMRAP","rir":"","note":"Toplam 25 tekrarı geçince ağırlık ekle"},{"name":"Front Squat","sets":3,"reps":"4-6","rir":"1-2","note":"+2 ısınma seti"}]},{"name":"Gün 2 · Tam vücut (bacak)","ex":[{"name":"Barbell Back Squat","sets":3,"reps":"4-8","rir":"1-2","note":"+2 ısınma seti"},{"name":"Dumbbell Pullover","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"},{"name":"Barbell Curl","sets":3,"reps":"6-8","rir":"1-2","note":"+2 ısınma seti"},{"name":"Close Grip Bench Press","sets":3,"reps":"6-8","rir":"1-2","note":"+2 ısınma seti"},{"name":"Dumbbell Shoulder Press","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"}]},{"name":"Gün 3 · Tam vücut (çekiş)","ex":[{"name":"Barbell Row","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"},{"name":"Underhand Pulldown","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"},{"name":"Romanian Deadlift","sets":3,"reps":"6-8","rir":"1-2","note":"+2 ısınma seti"},{"name":"Dumbbell Curl","sets":3,"reps":"8-10","rir":"1-2","note":"+2 ısınma seti"},{"name":"Dips","sets":3,"reps":"AMRAP","rir":"","note":"Toplam 25 tekrarı geçince ağırlık ekle"}]}],"extras":"Her harekette önce 2 hafif ısınma seti, sonra aynı kiloyla 3 çalışma seti. Burada yalnızca çalışma setlerini gir.","files":[],"log":[{"date":"2026-12-20","text":"Program eklendi","why":""}]}'::jsonb)
on conflict (col, id) do nothing;
