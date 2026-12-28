# 🏠 ARA 5619 · Curador · Segurança Doméstica

[![CI](https://github.com/allyxzs/ara5619/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5619/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5619/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5619/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5619/)

## Sobre
Agent local-first e trilíngue para **Segurança Doméstica** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🏠 Mapa de segurança doméstica
- 🏠 Diário de segurança doméstica
- 🏠 Perguntas sobre segurança doméstica
- 🏠 Próximos passos em segurança doméstica

## Print
![ARA 5619 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5619 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Orientações gerais e educativas: não substitui serviços de emergência nem autoridades oficiais. Em emergência, ligue para o número de emergência local.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5619.cr` with specs in `spec/ara5619_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
