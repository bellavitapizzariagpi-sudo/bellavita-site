# Segurança do site e do painel da Bella Vita

## Preço não pode ser alterado pelo cliente
- Com o banco ligado, o site **não manda preço nenhum**. Ele manda só as escolhas: sabores, borda, bebidas, quantidades e endereço.
- A função `criar_pedido`, que roda no Supabase, busca os preços no cardápio salvo no painel. Ela também:
  - aplica a regra do meio a meio (vale o sabor mais caro);
  - calcula o frete;
  - grava o pedido com o total certo.
- O cliente não consegue gravar direto na tabela de pedidos. Também não consegue ler pedidos, estoque, custos nem ajustes. Ele só lê o cardápio público.
- Frete: o banco calcula a distância em linha reta até o endereço. Pelas ruas, a distância nunca é menor que essa. Por isso, mesmo que alguém mande um km menor, o banco cobra pelo menos a distância em linha reta.
- Anti-abuso: no máximo 5 pedidos do mesmo WhatsApp a cada 10 minutos.
- O painel confere cada pedido com o cardápio. Se o valor for diferente, aparece o aviso vermelho "⚠ Valor não confere". Essa conferência também funciona no modo de demonstração.
- **Regra para a equipe:** o valor que vale é o do painel. A mensagem do WhatsApp pode ser editada pelo cliente antes de enviar.

## Chaves
- No site e no painel só pode ir a **chave publicável** do Supabase. Ela começa com `sb_publishable_`, ou é a antiga "anon". Essa chave é feita para ficar à mostra. Quem protege os dados são as regras do banco (RLS) no `docs/supabase.sql`.
- A chave **secret / service_role nunca** vai em arquivo do site. Se alguém colar essa chave por engano, o site e o painel recusam e ignoram.
- Senhas da equipe ficam no Supabase Auth (e-mail e senha de cada pessoa). Nada fica no código.
- A senha 1234 só existe no modo de demonstração. Esse modo grava apenas no próprio navegador e para de valer quando o banco é ligado.

## Ao ligar o Supabase
1. Rodar o `docs/supabase.sql` inteiro no SQL Editor.
2. Colocar a URL e a chave publicável no `index.html` (CONFIG.supabase) e no `admin.html` (SUPABASE).
3. Criar os usuários da equipe em Authentication › Users e desligar "Allow new users to sign up".
4. Entrar no painel e clicar em **Salvar alterações** em Configurações. Isso grava o cardápio no banco, e sem ele a função de pedido recusa.
