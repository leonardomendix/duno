-- Placar de cartas / Card scoreboard
-- PT: Cole tudo no Supabase > SQL Editor e clique em Run.
-- EN: Paste all of this into Supabase > SQL Editor and click Run.

create extension if not exists pgcrypto;

create table if not exists public.players (
  id uuid primary key default gen_random_uuid(),
  room text not null check (room ~ '^[a-z0-9-]{4,40}$'),
  name text not null check (char_length(name) between 1 and 30),
  color smallint not null default 0 check (color between 0 and 3),
  created_at timestamptz not null default now()
);

create table if not exists public.games (
  id uuid primary key default gen_random_uuid(),
  room text not null check (room ~ '^[a-z0-9-]{4,40}$'),
  name text not null check (char_length(name) between 1 and 30),
  created_at timestamptz not null default now()
);

create table if not exists public.wins (
  id uuid primary key default gen_random_uuid(),
  room text not null check (room ~ '^[a-z0-9-]{4,40}$'),
  game_id uuid not null references public.games(id) on delete cascade,
  player_id uuid not null references public.players(id) on delete cascade,
  created_at timestamptz not null default now()
);

create index if not exists players_room_idx on public.players(room);
create index if not exists games_room_idx on public.games(room);
create index if not exists wins_room_idx on public.wins(room);

-- PT: Sem login: quem tem o link da mesa pode ver e marcar pontos.
-- EN: No login: anyone with the table link can view and score.
do $$
declare t text;
begin
  foreach t in array array['players','games','wins'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('grant select, insert, update, delete on public.%I to anon', t);
    execute format('drop policy if exists "anon all" on public.%I', t);
    execute format('create policy "anon all" on public.%I for all to anon using (true) with check (true)', t);
  end loop;
end $$;

-- PT: Atualização ao vivo / EN: Live updates
alter publication supabase_realtime add table public.players, public.games, public.wins;
