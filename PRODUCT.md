# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Django 6 (templates + arquivos estáticos CSS/JS puros, sem framework de front-end), projeto em `C-Car/main`, apps `funcionarios`, `clientes`, `veiculos`, `vendas`.

## Users

- **Cliente (público):** pessoa interessada em comprar um carro de luxo, navegando a vitrine da CCAR para conhecer os modelos e entrar em contato.
- **Vendedor, funcionário e chefe (interno):** equipe da agência que registra vendas, cadastra clientes e acompanha comissões num painel separado da vitrine.

## Product Purpose

CCAR é uma agência de carros de luxo. O sistema tem duas faces: uma vitrine pública para apresentar o catálogo e um painel interno para gerir vendedores, comissões, clientes, funcionários (com hierarquia de chefe), veículos e vendas. É também trabalho de Banco de Dados da UERJ-IPRJ (professor Dener), então o front-end precisa expor bem os dados relacionais do esquema.

## Positioning

Uma agência de luxo com catálogo e gestão de vendas/comissões no mesmo sistema. Nome da marca: **CCAR**.

## Operating Context

- Projeto acadêmico em grupo (João Dias Stilben Teixeira, Eudes Vieira, Ítalo, Geliel Galhardo), versionado no GitHub.
- Primeira entrega do front-end: apenas a Home (hero + catálogo). Lista/detalhe de veículos, painel interno e login ficam para depois.

## Capabilities and Constraints

- Modelos de dados previstos: Funcionário (com `id_chefe` reflexivo), Vendedor (comissão %, meta), Cliente, Veículo, Venda, Comissão. Ainda não implementados.
- A imagem `C-Car/referencias/image.png` é a referência visual do usuário (site de montadora premium, tema escuro, hero com carro, faixa "explore a linha", cards de modelos, faixa de serviços). Servir de base de layout, sem copiar logo, nome ou fotos da marca da referência.
- Preços e especificações dos carros são dados de demonstração, a rotular como fictícios.

## Brand Commitments

- Nome: CCAR. Idioma da interface: português do Brasil.
- Visual pinado pelo usuário via imagem de referência (ver DESIGN.md quando existir).

## Evidence on Hand

- Imagem de referência em `C-Car/referencias/image.png`.
- Não há fotos, logotipo, depoimentos, preços reais ou estoque real da CCAR. Nada disso deve ser inventado como fato; fotos virão de banco gratuito com licença livre, a creditar.

## Product Principles

1. A vitrine e o painel interno compartilham a mesma identidade, mas a vitrine persuade e o painel opera.
2. Dados de demonstração são sempre rotulados como fictícios.
3. A estrutura de dados do banco guia o que a interface mostra (veículo, preço, vendedor responsável).
