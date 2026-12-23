-- CAM TCHIN TCHIN V10 — schéma initial Supabase
-- À exécuter une seule fois dans Supabase > SQL Editor.
-- Les tables sont protégées par RLS. Les joueurs ne peuvent modifier que leur propre profil.

create table if not exists public.player_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  pseudo text not null default 'Joueur' check (char_length(pseudo) between 1 and 20),
  matchs integer not null default 0 check (matchs >= 0),
  victoires integer not null default 0 check (victoires >= 0),
  nuls integer not null default 0 check (nuls >= 0),
  defaites integer not null default 0 check (defaites >= 0),
  buts_pour integer not null default 0 check (buts_pour >= 0),
  buts_contre integer not null default 0 check (buts_contre >= 0),
  updated_at timestamptz not null default now()
);

create table if not exists public.match_results (
  id uuid primary key default gen_random_uuid(),
  player_id uuid not null references auth.users(id) on delete cascade,
  team_id text not null,
  opponent_id text not null,
  score_for integer not null check (score_for between 0 and 50),
  score_against integer not null check (score_against between 0 and 50),
  mode text not null default 'solo',
  played_at timestamptz not null default now()
);

create index if not exists match_results_player_id_idx on public.match_results(player_id);
create index if not exists player_profiles_ranking_idx on public.player_profiles(victoires desc, buts_pour desc);

alter table public.player_profiles enable row level security;
alter table public.match_results enable row level security;

drop policy if exists "Public can read player profiles" on public.player_profiles;
create policy "Public can read player profiles"
  on public.player_profiles for select
  using (true);

drop policy if exists "Players create their own profile" on public.player_profiles;
create policy "Players create their own profile"
  on public.player_profiles for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "Players update their own profile" on public.player_profiles;
create policy "Players update their own profile"
  on public.player_profiles for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "Players read their own match records" on public.match_results;
create policy "Players read their own match records"
  on public.match_results for select
  to authenticated
  using (auth.uid() = player_id);

drop policy if exists "Players insert their own match records" on public.match_results;
create policy "Players insert their own match records"
  on public.match_results for insert
  to authenticated
  with check (auth.uid() = player_id);

grant select on public.player_profiles to anon, authenticated;
grant insert, update on public.player_profiles to authenticated;
grant select, insert on public.match_results to authenticated;
