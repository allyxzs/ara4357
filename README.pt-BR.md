# 💬 ARA 4357 · Cronista · Dublagem e legendas

[![CI](https://github.com/allyxzs/ara4357/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4357/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4357/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4357/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4357/)

## Sobre
Agent local-first e trilíngue para **Dublagem e legendas** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 💬 Sincronia labial
- 💬 Temporização de legendas
- 💬 Direção de voz
- 💬 Glossário

## Print
![ARA 4357 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4357 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4357.cr` with specs in `spec/ara4357_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
