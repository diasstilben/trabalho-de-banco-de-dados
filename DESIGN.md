---
name: CCAR
description: Vitrine escura de agência de carros de luxo, onde o carro é o único protagonista e o azul é a única cor de ação.
colors:
  fundo: "#0a0b0d"
  painel: "#111318"
  painel-2: "#171a21"
  linha: "rgb(255 255 255 / 0.11)"
  texto: "#f3f4f6"
  apagado: "#a9afb9"
  azul-acao: "#1d63e0"
  azul-acao-escuro: "#1651bd"
  azul-claro: "#5b93f5"
typography:
  display:
    fontFamily: "Archivo, Helvetica Neue, Arial, sans-serif"
    fontSize: "clamp(2rem, 4.6vw, 4rem)"
    fontWeight: 300
    lineHeight: 1.02
    letterSpacing: "-0.01em"
  headline:
    fontFamily: "Archivo, Helvetica Neue, Arial, sans-serif"
    fontSize: "clamp(1.375rem, 2.2vw, 1.75rem)"
    fontWeight: 400
    lineHeight: 1.55
    letterSpacing: "0.02em"
  title:
    fontFamily: "Archivo, Helvetica Neue, Arial, sans-serif"
    fontSize: "1.0625rem"
    fontWeight: 500
    lineHeight: 1.55
    letterSpacing: "0.02em"
  body:
    fontFamily: "Archivo, Helvetica Neue, Arial, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.55
  label:
    fontFamily: "Archivo, Helvetica Neue, Arial, sans-serif"
    fontSize: "0.9375rem"
    fontWeight: 600
    letterSpacing: "0.01em"
rounded:
  sm: "2px"
  md: "4px"
spacing:
  xs: "0.5rem"
  sm: "1rem"
  md: "1.5rem"
  lg: "2.5rem"
  xl: "4rem"
  gutter: "clamp(1.25rem, 4vw, 3.5rem)"
components:
  botao:
    backgroundColor: "{colors.azul-acao}"
    textColor: "#ffffff"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "0 2rem"
    height: "3rem"
  botao-hover:
    backgroundColor: "{colors.azul-acao-escuro}"
  carro:
    backgroundColor: "{colors.painel}"
    textColor: "{colors.texto}"
    rounded: "{rounded.md}"
    padding: "1rem 1.125rem 1.125rem"
  contato:
    backgroundColor: "{colors.painel}"
    textColor: "{colors.texto}"
    rounded: "{rounded.md}"
    padding: "2rem 1.5rem"
  servicos:
    backgroundColor: "{colors.fundo}"
    textColor: "{colors.texto}"
    rounded: "{rounded.md}"
    padding: "1.75rem 1.5rem"
  topo:
    backgroundColor: "{colors.fundo}"
    textColor: "{colors.texto}"
    height: "4.5rem"
---

# Design System: CCAR

## Overview

**Creative North Star: "O Showroom à Noite"**

A interface some em preto azulado e deixa o carro sob a luz. Fotografias grandes, painéis quase invisíveis separados por linhas finas, tipografia larga em caixa alta e um único azul reservado para a ação. Nada compete com o produto: sem sombras, sem ornamento, sem cor de decoração.

A densidade é calma e editorial: uma coluna de até 1360px, seções com muito ar vertical, a linha de modelos em cinco colunas sobre painéis de hairline. O tom é de montadora premium, contido e confiante, não de classificado.

**Key Characteristics:**
- Tema escuro único (`color-scheme: dark`), fundo #0a0b0d.
- Profundidade só por tom de painel e hairline branca a 11%; nenhuma sombra.
- Archivo variável, caixa alta nos títulos, largura estendida (font-stretch 105 a 118%).
- Um azul de ação; o azul claro só marca foco e ícones.
- Fotos de carro em sangria ou em painel 16:10, nunca em molduras decorativas.

## Colors

Paleta de neutros frios quase pretos com um único azul saturado.

### Primary
- **Azul de Ação** (#1d63e0, token `azul-acao`): fundo do botão primário e seleção de texto. Hover em **Azul de Ação Profundo** (#1651bd). Texto branco sobre ele.
- **Azul de Foco** (#5b93f5, token `azul-claro`): anel de foco (2px) e ícones da faixa de serviços. Nunca como fundo de botão.

### Neutral
- **Preto de Showroom** (#0a0b0d, `fundo`): página, topo, menu móvel.
- **Painel Grafite** (#111318, `painel`): cartões de carro, bloco de contato, rodapé.
- **Painel Elevado** (#171a21, `painel-2`): placeholder atrás das fotos.
- **Hairline** (rgb(255 255 255 / 0.11), `linha`): toda borda e divisória.
- **Branco Frio** (#f3f4f6, `texto`): texto principal.
- **Cinza Frio** (#a9afb9, `apagado`): texto de apoio, preços, notas, rodapé.

### Named Rules
**The One Blue Rule.** O azul de ação é a única cor cromática de preenchimento. Um botão azul por região; links são texto, não azul.

**The Cold Neutral Rule.** Todo cinza tem matiz azulado frio; nenhum cinza neutro puro ou bege entra no sistema.

## Typography

**Display Font:** Archivo (variável, eixos peso 100-900 e largura 62-125%, com Helvetica Neue, Arial, sans-serif)
**Body Font:** Archivo (mesma família)

**Character:** Uma só família jogando com largura e peso: títulos largos e leves em caixa alta, texto corrido normal e cinza. A variação vem do eixo de largura, não de uma segunda fonte.

### Hierarchy
- **Display** (300, clamp(2rem, 4.6vw, 4rem), 1.02): título do hero, caixa alta, font-stretch 108%, última linha em peso 500. Cai para 100% de largura no celular.
- **Headline** (400, clamp(1.375rem, 2.2vw, 1.75rem)): títulos de seção, caixa alta, tracking 0.02em, stretch 108%.
- **Title** (500, 1.0625rem): nome do carro, caixa alta, tracking 0.02em, stretch 105%.
- **Body** (400, 1rem, 1.55): texto corrido; apoio do hero em cinza frio, até 30rem.
- **Label** (600, 0.9375rem, 0.01em): botão. Links de seta em 500 e 0.9375rem; notas e preços em 0.8125rem; títulos de serviço em 600, caixa alta, tracking 0.04em.
- **Marca**: CCAR em 700, stretch 118%, tracking 0.22em.

### Named Rules
**The Wide Caps Rule.** Títulos são caixa alta com largura estendida e peso leve a regular; negrito pesado fica restrito à marca e a rótulos curtos.

**The Tabular Price Rule.** Preços usam números tabulares e o valor em peso 600 em branco, o resto em cinza.

## Layout

Coluna centralizada de no máximo 1360px com gutter fluido `clamp(1.25rem, 4vw, 3.5rem)`. Ordem da página: topo fixo de 4.5rem, hero de altura `clamp(30rem, 66svh, 44rem)`, linha de modelos, faixa de serviços, contato, rodapé. Ritmo vertical em múltiplos de 0.5rem: 3rem acima e 2.5rem abaixo da linha de modelos, 4rem abaixo de serviços e contato.

Modelos: grade de 5 colunas com 1rem de intervalo. Abaixo de 1100px vira carrossel horizontal com scroll-snap (colunas de 16rem a 34%; 78% abaixo de 640px). Serviços: 4 colunas, 2 abaixo de 1100px, 1 abaixo de 640px, com divisórias de hairline que se adaptam. Menu de navegação vira painel recolhível abaixo de 900px. No celular o hero empilha: foto em 56% da altura com máscara vertical, texto embaixo, botões em largura total.

## Elevation & Depth

Sistema plano: nenhuma `box-shadow` existe. Profundidade vem de três tons (fundo, painel, painel elevado) e de hairlines. A foto do hero se funde ao fundo por máscara de gradiente e um escurecimento inferior, não por sombra.

### Named Rules
**The No-Shadow Rule.** Superfícies são planas em repouso e em hover. O estado muda por cor, linha sublinhada ou zoom da foto (scale 1.05 em 0.9s), nunca por elevação.

## Shapes

Cantos quase retos: 2px nos botões, 4px em cartões, faixa de serviços e bloco de contato, 50% apenas no botão de menu. Bordas são sempre 1px hairline. Fotos cortam em retângulo 16:10 dentro do cartão com `overflow: hidden`. O logotipo é um anel com um "C" aberto e barra, desenhado em SVG com traço.

## Components

### Botão (`.botao`)
Retangular, 3rem de altura, padding 0 2rem, fundo azul de ação, texto branco 600. Hover escurece para #1651bd; ativo desce 1px. Foco: anel azul de foco 2px com offset 3px. No celular ocupa largura total.

### Link de seta (`.link-seta`)
Ação secundária: texto 500 com ícone de seta SVG; no hover a seta desliza 4px. Variante pequena em 0.8125rem cinza que clareia para branco no hover.

### Cartão de carro (`.carro`)
Painel grafite com hairline e raio de 4px. Foto 16:10 no topo, informação com padding 1rem 1.125rem: nome em caixa alta, "A partir de" em cinza com valor em branco 600, link de seta pequeno fixado na base. Hover amplia a foto.

### Faixa de serviços (`.servicos`)
Uma caixa de hairline com quatro células separadas por linhas verticais. Cada célula: ícone azul de foco de 2rem, título em caixa alta 600 e texto cinza. Sem fundo próprio, sem cartões soltos.

### Contato (`.contato`)
Painel grafite com hairline, título de seção, texto cinza e um botão primário alinhados em linha; empilha no celular.

### Topo (`.topo`)
Barra de 4.5rem, fixa, quase preta; ganha hairline inferior ao rolar. Logo à esquerda, links em 0.9375rem com sublinhado que cresce da esquerda no hover, "Área da equipe" empurrada à direita em cinza. Menu móvel em painel que desliza e esmaece.

### Rodapé (`.rodape`)
Painel grafite com hairline superior, marca e aviso em cinza, créditos de imagem em `details` com links sublinhados.

## Do's and Don'ts

### Do:
- **Do** manter o fundo em #0a0b0d e usar #111318 só para painéis que precisam se separar.
- **Do** separar com hairline rgb(255 255 255 / 0.11), 1px.
- **Do** reservar #1d63e0 para a ação principal, uma por região.
- **Do** usar Archivo em caixa alta com largura estendida nos títulos e peso 300 a 500.
- **Do** dar à foto do carro o maior espaço de cada bloco.
- **Do** usar o easing `cubic-bezier(0.16, 1, 0.3, 1)` e respeitar `prefers-reduced-motion`.
- **Do** usar ícones SVG em sprite, com `aria-hidden`.

### Don't:
- **Don't** adicionar sombras; profundidade é tom e hairline.
- **Don't** usar um segundo matiz de destaque nem azul em links de texto.
- **Don't** centralizar o hero sobre gradiente nem usar cartões de ícone como estrutura da página.
- **Don't** usar cantos arredondados grandes; o teto é 4px nos painéis.
- **Don't** usar o logotipo, nome ou foto da marca de referência.
- **Don't** usar cinza neutro puro; os cinzas são frios.
