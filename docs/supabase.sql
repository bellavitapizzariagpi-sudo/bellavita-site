-- Banco do painel da Bella Vita (Supabase > SQL Editor > New query > colar e Run)
create table if not exists pedidos (
  id uuid primary key default gen_random_uuid(),
  no text not null,
  criado timestamptz not null default now(),
  status text not null default 'novo',
  hist jsonb not null default '{}',
  baixado boolean not null default false,
  dados jsonb not null
);
create table if not exists painel (chave text primary key, valor jsonb not null);

alter table pedidos enable row level security;
alter table painel enable row level security;

-- o site (cliente, sem login) só pode CRIAR pedido novo; não lê nem altera nada
create policy "site cria pedido" on pedidos for insert to anon
  with check (status = 'novo' and baixado = false and hist = '{}'::jsonb);
-- a equipe (logada no painel) lê e atualiza pedidos, estoque e ajustes
create policy "equipe le pedidos" on pedidos for select to authenticated using (true);
create policy "equipe atualiza pedidos" on pedidos for update to authenticated using (true) with check (true);
create policy "equipe painel" on painel for all to authenticated using (true) with check (true);
-- o site lê só o cardápio (preços, entrega, Pix, horário). Custos, estoque e ajustes continuam fechados.
create policy "site le cardapio" on painel for select to anon using (chave = 'cardapio');
-- Depois: Authentication > Users > Add user (e-mail e senha de cada pessoa da equipe)
-- e desligue "Allow new users to sign up" em Authentication > Sign In / Providers.
