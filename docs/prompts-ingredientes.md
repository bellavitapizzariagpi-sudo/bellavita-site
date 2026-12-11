# Prompts das camadas de ingredientes (Gemini · Nano Banana)

Cada ingrediente vira uma camada que o site empilha em cima da massa. Quando o cliente desmarca um ingrediente no montador, aquela camada some da miniatura. Na pizza de 2 ou 3 sabores, cada fatia mostra os ingredientes do seu sabor.

Enquanto as fotos não chegam, o site usa um desenho provisório de cada ingrediente. Assim a função já está funcionando.

## Como gerar para as camadas encaixarem
1. Gere primeiro a **massa** (prompt 1). Ela é a referência de tamanho para todas as outras.
2. Para cada ingrediente, **envie a imagem da massa junto com o prompt**, para o Gemini manter o mesmo tamanho e posição.
3. Todas as imagens: **quadradas (1:1), vista exatamente de cima, fundo azul puro e liso (#0000FF)**. Eu tiro o azul e deixo transparente. O azul foi escolhido porque nenhum ingrediente é azul.
4. Me mande as imagens aqui com o nome do ingrediente que eu coloco no site.

---

## 1. Massa (base, gerar do zero) · `massa`
> Fotografia ultrarrealista vista exatamente de cima (90 graus) de uma base de pizza assada em forno a lenha, sem nenhum molho e sem nenhum recheio: só a massa assada, com a borda estufada, dourada e com pontinhos tostados, e o centro liso e claro. A pizza é um círculo perfeito, centralizado, ocupando 92% da largura da imagem. Fundo azul puro e liso, cor exata #0000FF, sem sombra, sem textura, sem mesa e sem prato. Formato quadrado 1:1, alta resolução, luz suave e uniforme vinda de cima.

## 2. Modelo para cada ingrediente (enviar junto com a imagem da massa)
> Use a imagem enviada só como referência de tamanho e posição. Gere uma nova imagem quadrada 1:1, vista exatamente de cima, com fundo azul puro e liso, cor exata #0000FF, contendo **somente** INGREDIENTE, já assado em forno a lenha, espalhado de forma natural dentro do círculo central onde fica o recheio (sem passar para a borda da massa). Não mostre a massa, a borda, o molho nem outros ingredientes: só INGREDIENTE flutuando sobre o azul. Mesma escala, mesma luz suave vinda de cima, fotografia ultrarrealista, sem sombra no fundo, sem texto.

Troque INGREDIENTE pela descrição abaixo:

| Ingrediente | Nome do arquivo | Descrição para colocar no prompt |
|---|---|---|
| Molho | `molho` | uma camada de molho de tomate vermelho e rústico cobrindo todo o círculo central, como um disco contínuo |
| Muçarela | `mucarela` | muçarela derretida e levemente gratinada, com manchas douradas, cobrindo quase todo o círculo central de forma irregular |
| Bacon | `bacon` | cerca de 12 pedaços de bacon em cubos e tiras, crocantes e dourados |
| Tomate | `tomate` | cerca de 9 rodelas de tomate fresco, levemente murchas do forno |
| Cebola | `cebola` | anéis finos de cebola branca, levemente translúcidos e assados |
| Orégano | `oregano` | orégano seco salpicado de forma bem espalhada e fina |
| Calabresa | `calabresa` | cerca de 14 rodelas de linguiça calabresa defumada, levemente curvadas e brilhando |
| Azeitona | `azeitona` | cerca de 10 azeitonas pretas cortadas em rodelas e algumas inteiras |
| Frango desfiado | `frango-desfiado` | frango desfiado temperado, em fiapos dourados espalhados |
| Milho | `milho` | grãos de milho verde amarelos espalhados |
| Catupiry | `catupiry` | cerca de 10 porções de requeijão cremoso tipo catupiry, branco e levemente dourado nas pontas |
| Presunto | `presunto` | fatias de presunto cortadas em tiras e quadradinhos, rosadas |
| Ovo | `ovo` | rodelas de ovo cozido, com a gema amarela bem visível |
| Cheddar | `cheddar` | porções de cheddar cremoso laranja derretido, em gotas grandes |
| Carne de sol | `carne-de-sol` | pedaços de carne de sol desfiada e acebolada, bem dourada |
| Banana da terra | `banana-da-terra` | fatias de banana da terra frita e caramelizada |
| Carne de sol ao creme | `carne-de-sol-ao-creme` | carne de sol desfiada envolvida em creme branco, em porções espalhadas |
| Pimenta biquinho | `pimenta-biquinho` | cerca de 16 pimentas biquinho vermelhas, pequenas e brilhantes |
| Pimentão | `pimentao` | tiras finas de pimentão verde e vermelho assado |
| Frango com creme | `frango-com-creme` | frango desfiado envolvido em creme branco, em porções espalhadas |

---

## Dicas
- Se o Gemini colocar sombra ou uma mesa no fundo, repita a frase "fundo azul puro e liso #0000FF, sem sombra".
- Se algum ingrediente sair fora do círculo ou grande demais, peça "menor, só dentro do círculo central".
- Se um ingrediente novo entrar no cardápio, use o mesmo modelo e me diga o nome.
