# ADR-0004: Flyway para migrações de banco

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

O schema do PostgreSQL precisa ser versionado e reproduzível.

## Decisão

Usar Flyway com migrações SQL em `src/main/resources/db/migration`, e `spring.jpa.hibernate.ddl-auto=validate`. Migrações já commitadas nunca são alteradas.

## Consequências

O schema fica explícito e versionado, e exige escrever SQL. O Hibernate só valida o schema, não o altera.

## Alternativas consideradas

- Liquibase — mais verboso.
- Hibernate ddl-auto — esconde o schema e não é usado em produção.
