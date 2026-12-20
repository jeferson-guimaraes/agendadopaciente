# Banco de dados — Modelo ER

> Rascunho conceitual. Tamanhos das colunas serão definidos antes da primeira migração.

```mermaid
erDiagram
    USUARIO ||--o{ ESPECIALIDADE : possui
    ESPECIALIDADE ||--o{ REGISTRO : contem

    USUARIO {
        bigint id PK
        texto email UK
        texto senha_hash
        timestamp criado_em
        timestamp atualizado_em
    }
    ESPECIALIDADE {
        bigint id PK
        bigint usuario_id FK
        texto nome "UK (usuario_id, lower(nome))"
        timestamp criado_em
        timestamp atualizado_em
    }
    REGISTRO {
        bigint id PK
        bigint especialidade_id FK "ON DELETE CASCADE"
        date data
        texto observacao
        texto medico "opcional"
        timestamp criado_em
        timestamp atualizado_em
    }
```

## Regras

- `registro.especialidade_id` → `especialidade.id` com `ON DELETE CASCADE`.
- IDs `bigint` gerados por identity.
- Todas as tabelas têm `criado_em` e `atualizado_em`, preenchidas via Spring Data Auditing.
- `usuario.email` é único e gravado normalizado (minúsculas, sem espaços nas pontas).
- Índice único em `(especialidade.usuario_id, lower(especialidade.nome))`: a unicidade ignora
  maiúsculas/minúsculas, mas o nome é exibido como o usuário digitou (sem espaços nas pontas).
- Tabelas e colunas em português, `snake_case`, sem acentos.
- Schema versionado com Flyway (`src/main/resources/db/migration`).

## Em aberto

- Demais campos de `usuario` (nome?).
- Tamanhos das colunas de texto.
- Exclusão de `usuario` também em cascata?
