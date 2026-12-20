# Visão geral

## Objetivo

Ajudar pessoas a manterem seu histórico médico organizado de forma simples e prática.

## Escopo (MVP)

- Cadastro e login de usuário.
- Cadastro de **especialidades** (categorias) com nome livre.
- Cadastro de **registros** dentro de cada especialidade.
- Cada usuário só acessa os próprios dados.

## Fora do escopo (por enquanto)

- Interface web/mobile (a API poderá ser consumida por um frontend no futuro).
- Refresh token.
- Compartilhamento de dados entre usuários.

## Glossário

| Termo | Definição |
|---|---|
| Usuário | Pessoa que usa o sistema e é dona dos próprios dados. |
| Especialidade | Categoria criada pelo usuário, geralmente uma especialidade médica (ex.: Dermatologista). O nome é livre. |
| Registro | Anotação datada dentro de uma especialidade: uma consulta, uma mudança de dose, um exame etc. |

## Exemplo

```
Especialidade: Dermatologista
├── Registro — 01/12/2026 — "Passei na consulta e me foi receitado remédio x, dose y, z vezes ao dia"
└── Registro — 07/12/2026 — "Aumentei a dose para y+1, z vezes ao dia"
```
