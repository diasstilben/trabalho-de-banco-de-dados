---
version: 1
slug: "c-car-main-templates-vitrine-home-html"
primary_target: "C-Car/main/templates/vitrine/home.html"
related_targets: []
---

# Home da vitrine CCAR

Mode: Persuade. Visitante: comprador de carro de luxo, no desktop ou celular, decidindo se a CCAR é a agência para contatar. Ação: ver modelos / falar com um vendedor. Conteúdo: 5 modelos com fotos livres (Wikimedia Commons, creditadas), preços ilustrativos rotulados. Restrições: Django templates, CSS/JS puros, sem logo/foto/nome da marca da referência (C-Car/referencias/image.png). Visual pinado pelo usuário via essa imagem: tema escuro, hero com carro, faixa de modelos, faixa de serviços.

## Direction contract

THESIS: Um showroom à noite: o carro é o único protagonista e a interface some em preto, com um azul de ação. Recusa o hero centralizado com gradiente e os cartões de ícone como estrutura da página.

OWN-WORLD: Preto azulado (#0a0b0d), painéis #111318, linhas finas brancas a 10%, texto #f3f4f6 e cinza frio #a9afb9, um único azul de ação (#1d63e0). Archivo em caixa alta, peso regular nos títulos, tracking aberto; sem sombras, só hairlines e fotos. Logotipo CCAR desenhado em SVG (anel dividido + letras largas).

STORY: O visitante entende em segundos que é uma agência de carros de luxo, vê a linha de modelos com preço a partir de, e sabe que pode falar com um vendedor ou financiar. Age em "Ver modelos" ou "Falar com um vendedor".

FIRST VIEWPORT: Barra de navegação preta de 72px no topo (logo à esquerda, 4 links e "Área da equipe"; sem ícones de busca/local/conta, pois não há essas funções). Abaixo, foto de carro em sangria total com escurecimento à esquerda; título em caixa alta em duas linhas (~5rem), texto de apoio de duas linhas, botão azul "Ver modelos" e link "Falar com um vendedor". A faixa "Conheça a linha" já aparece cortada no fim da dobra.

FORM: Vitrine de montadora premium em coluna única, ordem: hero, linha de modelos em 5 colunas, faixa de 4 serviços, rodapé com créditos. seed: none (roll skipped; o usuário apontou a imagem de referência como base do layout, sem fixar mundo visual próprio, então o mundo é derivado dela).

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance.
