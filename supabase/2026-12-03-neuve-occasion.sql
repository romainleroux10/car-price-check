-- Mise à jour du 3 décembre 2026 : voiture neuve ou d'occasion.
-- À coller une fois dans Supabase > SQL Editor > New query, puis "Run".
alter table public.simulations
  add column if not exists condition text not null default 'new' check (condition in ('new', 'used')),
  add column if not exists car_year int check (car_year is null or car_year between 1990 and 2030),
  add column if not exists mileage int check (mileage is null or (mileage >= 0 and mileage < 2000000));
notify pgrst, 'reload schema';
