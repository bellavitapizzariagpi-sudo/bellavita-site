# Prompts do fundo em parallax (Gemini · Nano Banana)

O fundo fica atrás do site inteiro, sem prender a rolagem. São duas camadas:

1. **A mesa com a pizza sendo montada** (5 fotos da mesma cena). Conforme a pessoa desce a página, uma foto vai dando lugar à próxima: massa, molho, queijo, recheio e pizza assada.
2. **Farinha no ar** (1 foto). Fica na frente e anda mais rápido, o que dá a sensação de profundidade.

O texto e o cardápio ficam por cima, em painéis escuros, então tudo continua fácil de ler.

## O segredo para as 5 fotos combinarem
As 5 fotos precisam ter **exatamente o mesmo enquadramento**, senão a troca fica pulando. Por isso:
- Gere só a **foto 1** do zero.
- Para as fotos 2 a 5, **envie a foto anterior** ao Gemini junto com o prompt de edição. Ele altera só a pizza e mantém o resto igual.
- Se alguma sair com a mesa ou a câmera diferentes, gere de novo antes de seguir.

---

## Foto 1: massa aberta (gerar do zero)
Salvar como `img/fundo-1-massa.jpg`

> Fotografia gastronômica ultrarrealista, formato horizontal 16:9, em alta resolução. Vista de cima (90 graus) de uma bancada rústica de madeira escura e gasta de uma pizzaria artesanal, à noite. No centro-direita da imagem, um disco de massa de pizza crua, recém-aberto à mão, com borda levemente mais alta, textura de massa de fermentação natural com pequenas bolhas e farinha de semolina espalhada por cima. Em volta, espalhados de forma natural e sem cobrir o centro: farinha polvilhada na madeira, um pote de cerâmica com molho de tomate, uma tigela com muçarela de búfala, folhas de manjericão fresco, tomates San Marzano, um fio de azeite numa garrafinha de vidro, uma pá de madeira de pizza parcialmente fora do quadro. Iluminação quente e lateral vinda da direita, como a luz alaranjada de um forno a lenha fora do quadro, com sombras suaves e profundas, lado esquerdo mais escuro. Tons escuros e quentes, aparência de fotografia de revista de gastronomia, lente 50 mm, nitidez alta, textura real da madeira e da farinha. Sem pessoas, sem mãos, sem texto, sem logotipo, sem marca d'água.

## Foto 2: molho (editar a foto 1)
Salvar como `img/fundo-2-molho.jpg`

> Edite esta foto. Mantenha exatamente a mesma câmera, enquadramento, mesa, objetos, luz e posição da massa. Altere só a massa: espalhe molho de tomate vermelho e rústico sobre ela, em espiral, deixando a borda de massa limpa, com textura real de tomate pelado amassado e algumas gotas de azeite brilhando. O pote de molho agora está um pouco mais vazio, com uma colher apoiada. Não mude mais nada.

## Foto 3: queijo (editar a foto 2)
Salvar como `img/fundo-3-queijo.jpg`

> Edite esta foto. Mantenha exatamente a mesma câmera, enquadramento, mesa, objetos, luz e posição da pizza. Altere só a pizza: coloque pedaços rasgados de muçarela fresca espalhados sobre o molho, ainda crus e brancos, com o vermelho do molho aparecendo entre eles. A tigela de muçarela agora está pela metade. Não mude mais nada.

## Foto 4: recheio (editar a foto 3)
Salvar como `img/fundo-4-recheio.jpg`

> Edite esta foto. Mantenha exatamente a mesma câmera, enquadramento, mesa, objetos, luz e posição da pizza. Altere só a pizza: adicione fatias finas de pepperoni, algumas azeitonas pretas e cogumelos fatiados distribuídos de forma natural sobre o queijo cru. Não mude mais nada.

## Foto 5: pizza assada (editar a foto 4)
Salvar como `img/fundo-5-assada.jpg`

> Edite esta foto. Mantenha exatamente a mesma câmera, enquadramento, mesa, objetos, luz e posição da pizza. Transforme a pizza crua em pizza recém-saída do forno a lenha: borda estufada, dourada e com pontos tostados (leopardo), queijo derretido e borbulhando com partes douradas, pepperoni levemente curvado e brilhando, folhas de manjericão fresco colocadas por cima e um fio de azeite. Um leve vapor subindo da pizza. Não mude mais nada.

---

## Farinha no ar (camada da frente)
Salvar como `img/fundo-frente-farinha.jpg`

> Imagem vertical 3:4 em alta resolução de partículas de farinha de trigo suspensas no ar, sobre um fundo totalmente preto e liso (#000000). Partículas de tamanhos variados, algumas nítidas e outras desfocadas, como poeira fina iluminada por uma luz quente lateral, com densidade baixa e espalhadas por toda a imagem de forma irregular, com áreas vazias. Apenas a farinha e o preto. Sem objetos, sem mesa, sem texto.

O preto some no site, e só a farinha aparece por cima.

---

## Versões para celular (opcional)
No celular, o site corta o centro das fotos horizontais, o que já funciona bem porque a pizza está no meio. Se quiser fotos próprias para celular, envie cada uma das 5 fotos ao Gemini com o prompt abaixo e salve com `-cel` no nome (`img/fundo-1-massa-cel.jpg` e assim por diante).

> Expanda esta foto para o formato vertical 9:16, mantendo a pizza e a mesa exatamente iguais e completando a madeira, a farinha e os objetos em cima e embaixo de forma natural. Não mude a pizza.

## Depois de gerar
Coloque os arquivos numa pasta `img` ao lado do `index.html` (ou me mande as imagens aqui que eu coloco). Os nomes já estão configurados no site, então não precisa mexer no código.
