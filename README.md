# Bella Vita Pizzaria

Site da Bella Vita Pizzaria (Gurupi, TO): cardápio, montador de pizza inteira ou meio a meio (cobra o sabor mais caro), carrinho e pedidos pelo WhatsApp, com frete calculado pela distância de carro.

É um site estático (`index.html`), publicado pelo GitHub Pages: cada alteração na branch `main` vai para o ar em 1 a 2 minutos.

- Site: https://gearbest181081-cmd.github.io/bella-vita-pizzaria/
- Painel da equipe: https://gearbest181081-cmd.github.io/bella-vita-pizzaria/admin.html

Sem banco ligado, o painel roda em modo de demonstração (dados só no navegador). Para ligar o Supabase, veja `docs/SEGURANCA.md` e `docs/supabase.sql`.

## Como trocar os dados
Tudo fica no objeto `CONFIG`, no começo do `<script>` do `index.html`: nome, WhatsApp, endereço, horário, sabores, preços, bordas, bebidas e faixas de frete.

## Privacidade (LGPD)

- A página "Privacidade e cookies" abre pelo rodapé, pelo checkout e pelo endereço `.../#privacidade`.
- Os dados dela ficam em `CONFIG.privacidade` no `index.html`. **Falta preencher:** `razaoSocial`, `cnpj`, `contatoPrivacidade` (e-mail) e `prazoGuarda`. Vazios, o site usa o nome da pizzaria, esconde o CNPJ, usa o WhatsApp como contato e um prazo genérico.
- O site não usa cookies nem rastreamento. Se um dia entrar Google Analytics, Pixel do Facebook ou anúncios, é obrigatório colocar antes um aviso de cookies com Aceitar e Recusar (guia da ANPD).
- Os dados do cliente só ficam salvos no aparelho se ele marcar "Lembrar meus dados". O botão "Apagar meus dados deste aparelho" limpa tudo.
- As fontes ficam em `fonts/` (sem Google Fonts), para não enviar o IP do cliente ao Google.

## Imagens
- `img/fundo-*.jpg`: fotos do fundo em parallax (a pizza desmonta conforme a página rola).
- `img/ing/<ingrediente>.png`: camadas de cada ingrediente para a miniatura do montador (ingrediente sem foto fica de fora da miniatura).
- Prompts para gerar as imagens: pasta `docs/`.

## Serviços usados no frete
- ViaCEP (busca de CEP), Nominatim/OpenStreetMap (endereço no mapa) e OSRM (rota pelas ruas). Todos gratuitos e públicos, sem chave.
