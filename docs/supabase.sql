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

-- Projetos novos do Supabase não liberam as tabelas sozinhos para a API (sem "auto-grant").
-- Por isso as permissões vão escritas aqui. As regras (RLS) abaixo continuam decidindo o que cada um vê.
grant usage on schema public to anon, authenticated;
grant select, update on pedidos to authenticated;
grant select, insert, update on painel to authenticated;
grant select on painel to anon;

-- o site (cliente, sem login) NÃO grava direto na tabela: só pela função criar_pedido (mais abaixo),
-- que recalcula todos os preços no servidor. Assim ninguém consegue mandar pedido com preço alterado.
-- a equipe (logada no painel) lê e atualiza pedidos, estoque e ajustes
create policy "equipe le pedidos" on pedidos for select to authenticated using (true);
create policy "equipe atualiza pedidos" on pedidos for update to authenticated using (true) with check (true);
create policy "equipe painel" on painel for all to authenticated using (true) with check (true);
-- o site lê só o cardápio (preços, entrega, Pix, horário). Custos, estoque e ajustes continuam fechados.
create policy "site le cardapio" on painel for select to anon using (chave = 'cardapio');
-- Depois: Authentication > Users > Add user (e-mail e senha de cada pessoa da equipe)
-- e desligue "Allow new users to sign up" em Authentication > Sign In / Providers.

-- =====================================================================
-- SEGURANÇA DE PREÇO: o pedido é montado e calculado AQUI, no banco.
-- O site manda só as escolhas (sabores, borda, bebidas, quantidades, endereço).
-- Preço de cada item, frete e total saem do cardápio salvo no painel.
-- =====================================================================
revoke insert, update, delete on pedidos from anon;
revoke insert, update, delete on painel from anon;

create or replace function criar_pedido(p jsonb) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  card jsonb; fr jsonb; it jsonb; sb jsonb; f jsonb; sabs jsonb; sem jsonb; ings jsonb;
  itens jsonb := '[]'; q int; n int; preco numeric; maxp numeric; bp numeric; bn text;
  sub numeric := 0; taxa numeric := 0; kmc numeric; kmr numeric; km numeric; lat numeric; lon numeric;
  nome text; tel text; pag text; ent boolean; numero text; acombinar boolean := false; novo_id uuid;
begin
  select valor into card from painel where chave = 'cardapio';
  if card is null then raise exception 'Cardápio ainda não foi salvo no painel'; end if;

  nome := left(btrim(coalesce(p->'cliente'->>'nome', '')), 80);
  tel  := regexp_replace(coalesce(p->'cliente'->>'tel', ''), '\D', '', 'g');
  if length(nome) < 2 or length(tel) not between 10 and 11 then raise exception 'Nome ou WhatsApp inválido'; end if;
  -- anti-abuso: no máximo 5 pedidos do mesmo WhatsApp a cada 10 minutos
  if (select count(*) from pedidos where dados->'cliente'->>'telDig' = tel and criado > now() - interval '10 minutes') >= 5
    then raise exception 'Muitos pedidos seguidos. Fale com a pizzaria pelo WhatsApp.'; end if;

  if jsonb_typeof(p->'itens') <> 'array' or jsonb_array_length(p->'itens') not between 1 and 30 then raise exception 'Pedido vazio ou grande demais'; end if;

  for it in select * from jsonb_array_elements(p->'itens') loop
    q := coalesce((it->>'q')::int, 0);
    if q not between 1 and 20 then raise exception 'Quantidade inválida'; end if;
    if it->>'tipo' = 'bebida' then
      select b into f from jsonb_array_elements(card->'bebidas') b where b->>'id' = it->>'id' and coalesce((b->>'ativo')::boolean, true);
      if f is null then raise exception 'Bebida indisponível'; end if;
      preco := (f->>'preco')::numeric;
      itens := itens || jsonb_build_object('tipo', 'bebida', 'nome', f->>'nome', 'q', q, 'preco', preco);
    else
      n := jsonb_array_length(coalesce(it->'sabores', '[]'));
      if n not between 1 and 2 then raise exception 'Pizza com número de sabores inválido'; end if;
      maxp := 0; sabs := '[]';
      for sb in select * from jsonb_array_elements(it->'sabores') loop
        select s into f from jsonb_array_elements(card->'sabores') s where s->>'id' = sb->>'id' and coalesce((s->>'ativo')::boolean, true);
        if f is null then raise exception 'Sabor indisponível'; end if;
        if jsonb_array_length(coalesce(sb->'add', '[]')) > 0 then raise exception 'Adicional não disponível'; end if;
        maxp := greatest(maxp, (f->>'preco')::numeric);       -- meio a meio: vale o sabor mais caro
        select coalesce(jsonb_agg(x), '[]') into sem from jsonb_array_elements_text(coalesce(sb->'sem', '[]')) x where (f->'ingredientes') ? x;
        select coalesce(jsonb_agg(x), '[]') into ings from jsonb_array_elements_text(f->'ingredientes') x where not (sem ? x);
        sabs := sabs || jsonb_build_object('nome', f->>'nome', 'sem', sem, 'add', '[]'::jsonb, 'ingredientes', ings);
      end loop;
      bp := 0; bn := '';
      if coalesce(it->>'borda', '') <> '' then
        select b into f from jsonb_array_elements(card->'bordas') b where b->>'nome' = it->>'borda' and coalesce((b->>'ativo')::boolean, true);
        if f is null then raise exception 'Borda indisponível'; end if;
        bp := coalesce((f->>'preco')::numeric, 0); bn := case when bp > 0 then f->>'nome' else '' end;
      end if;
      preco := maxp + bp;
      itens := itens || jsonb_build_object('tipo', 'pizza', 'q', q, 'preco', preco, 'borda', bn, 'obs', left(coalesce(it->>'obs', ''), 140), 'sabores', sabs);
    end if;
    sub := sub + preco * q;
  end loop;

  ent := coalesce((p->>'entrega')::boolean, false);
  if ent then
    fr := card->'frete';
    lat := (p->>'lat')::numeric; lon := (p->>'lon')::numeric; kmc := coalesce((p->>'km')::numeric, 0);
    if lat is null or lon is null or fr->'origem' is null then
      acombinar := true;                                        -- sem localização: taxa combinada no WhatsApp
    else
      -- distância em linha reta (a distância pelas ruas nunca é menor que isso)
      kmr := 2 * 6371 * asin(sqrt(power(sin(radians(lat - (fr->'origem'->>'lat')::numeric) / 2), 2)
             + cos(radians((fr->'origem'->>'lat')::numeric)) * cos(radians(lat)) * power(sin(radians(lon - (fr->'origem'->>'lon')::numeric) / 2), 2)));
      km := round(greatest(kmc, kmr), 1);
      if kmc > kmr * 3 + 2 then km := round(kmr * 1.4, 1); end if;   -- km informado absurdo: usa estimativa
      if km > coalesce((fr->>'maxKm')::numeric, 15) then acombinar := true;
      else taxa := round(coalesce((fr->>'taxaFixa')::numeric, 0) + coalesce((fr->>'porKm')::numeric, 0) * km, 2); end if;
    end if;
  end if;

  pag := p->>'pagamento';
  if pag not in ('Pix', 'Cartão na entrega', 'Dinheiro') then raise exception 'Forma de pagamento inválida'; end if;
  numero := p->>'no';
  if numero is null or numero !~ '^\d{4}-\d{4}$' then numero := to_char(now() at time zone 'America/Araguaina', 'DDMM') || '-' || (1000 + floor(random() * 9000))::int; end if;

  insert into pedidos (no, status, dados) values (numero, 'novo', jsonb_build_object(
    'cliente', jsonb_build_object('nome', nome, 'tel', left(p->'cliente'->>'tel', 20), 'telDig', tel),
    'entrega', ent, 'endereco', left(coalesce(p->>'endereco', ''), 200), 'km', km, 'lat', lat, 'lon', lon,
    'taxa', taxa, 'freteACombinar', acombinar, 'subtotal', sub, 'total', sub + taxa,
    'pagamento', pag, 'troco', left(coalesce(p->>'troco', ''), 20), 'pixNome', left(coalesce(p->>'pixNome', ''), 80),
    'obs', left(coalesce(p->>'obs', ''), 200), 'itens', itens, 'calculadoNoServidor', true))
  returning id into novo_id;
  return jsonb_build_object('id', novo_id, 'no', numero, 'subtotal', sub, 'taxa', taxa, 'total', sub + taxa, 'freteACombinar', acombinar);
end $$;

revoke all on function criar_pedido(jsonb) from public;
grant execute on function criar_pedido(jsonb) to anon, authenticated;
