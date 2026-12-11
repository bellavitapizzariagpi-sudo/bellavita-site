# Bella Vita Pizzaria

Site da Bella Vita Pizzaria (Gurupi, TO): cardápio, montador de pizza com até 3 sabores, carrinho e pedidos pelo WhatsApp, com frete calculado pela distância de carro.

É um site estático (um único `index.html`), sem servidor e sem banco de dados.

## Como trocar os dados
Tudo fica no objeto `CONFIG`, no começo do `<script>` do `index.html`: nome, WhatsApp, endereço, horário, sabores, preços, bordas, bebidas e faixas de frete.

## Imagens
- `img/fundo-*.jpg`: fotos do fundo em parallax (a pizza desmonta conforme a página rola).
- `img/ing/<ingrediente>.png`: camadas de cada ingrediente para a miniatura do montador (opcional; sem elas o site usa um desenho provisório).
- Prompts para gerar as imagens: pasta `docs/`.

## Serviços usados no frete
- ViaCEP (busca de CEP), Nominatim/OpenStreetMap (endereço no mapa) e OSRM (rota pelas ruas). Todos gratuitos e públicos, sem chave.
