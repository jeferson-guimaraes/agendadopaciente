# ADR-0007: Docker Compose para o ambiente

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

O ambiente precisa de PostgreSQL e deve ser fácil de reproduzir.

## Decisão

`docker compose` com o Postgres (uso diário com a app rodando na IDE) e um `Dockerfile` multi-stage para rodar a aplicação em container.

## Consequências

O ambiente sobe com um comando e é igual em qualquer máquina.

## Alternativas consideradas

- Só o Postgres no Compose — adiaria a containerização da app.
