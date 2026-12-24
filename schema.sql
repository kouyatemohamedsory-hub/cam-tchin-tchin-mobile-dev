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

-- ============ V10 : statistiques calculées par le serveur ============
-- Réexécutable sans perte de données. Le navigateur ne peut plus écrire ses statistiques.
revoke all on public.player_profiles from anon, authenticated;
revoke all on public.match_results from anon, authenticated;
grant select on public.player_profiles to anon, authenticated;
grant insert (id, pseudo), update (id, pseudo) on public.player_profiles to authenticated;
grant select on public.match_results to authenticated;
grant insert (player_id, team_id, opponent_id, score_for, score_against, mode) on public.match_results to authenticated;

create or replace function public.ctt_appliquer_match() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.score_for > 30 or new.score_against > 30 then
    raise exception 'score invraisemblable';
  end if;
  new.played_at := now();
  insert into player_profiles (id) values (new.player_id) on conflict (id) do nothing;
  perform 1 from player_profiles where id = new.player_id for update;
  if exists (select 1 from match_results where player_id = new.player_id and played_at > now() - interval '90 seconds') then
    raise exception 'matchs trop rapprochés';
  end if;
  update player_profiles set
    matchs = matchs + 1,
    victoires = victoires + (new.score_for > new.score_against)::int,
    nuls = nuls + (new.score_for = new.score_against)::int,
    defaites = defaites + (new.score_for < new.score_against)::int,
    buts_pour = buts_pour + new.score_for,
    buts_contre = buts_contre + new.score_against,
    updated_at = now()
  where id = new.player_id;
  return new;
end $$;

drop trigger if exists ctt_match on public.match_results;
create trigger ctt_match before insert on public.match_results
  for each row execute function public.ctt_appliquer_match();
