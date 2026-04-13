-- Cola no SQL Editor do Supabase

create table if not exists users (
  nome text primary key,
  pin  text not null,
  created_at timestamptz default now()
);

create table if not exists predictions (
  user_nome text references users(nome) on delete cascade,
  jogo_id   int not null,
  gol_a     int not null check (gol_a >= 0),
  gol_b     int not null check (gol_b >= 0),
  updated_at timestamptz default now(),
  primary key (user_nome, jogo_id)
);

create table if not exists results (
  jogo_id int primary key,
  res_a   int not null check (res_a >= 0),
  res_b   int not null check (res_b >= 0),
  updated_at timestamptz default now()
);

create index if not exists idx_predictions_jogo on predictions(jogo_id);
