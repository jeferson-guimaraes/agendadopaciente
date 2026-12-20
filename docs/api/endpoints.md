# API — Endpoints

Contrato da API REST. A documentação interativa fica no Swagger UI (SpringDoc) com a aplicação
rodando; este arquivo registra o contrato acordado **antes** da implementação.

## Convenções

- JSON no corpo das requisições e respostas.
- Erros no formato `ProblemDetail` (RFC 9457).
- Rotas autenticadas exigem o header `Authorization: Bearer <token>`.
- Todas as rotas têm o prefixo **`/api/v1`**.
- Datas no formato ISO 8601 **`AAAA-MM-DD`** (ex.: `2026-12-01`).

## Em aberto

- Rotas de cada módulo (autenticação, especialidades, registros).
