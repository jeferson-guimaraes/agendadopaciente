# ADR-0012: Exclusão em cascata no banco

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

Excluir uma especialidade deve excluir junto todos os seus registros.

## Decisão

A cascata é implementada no banco (`ON DELETE CASCADE` na FK de `registro`), definida na migração Flyway, e não via `cascade` do JPA.

## Consequências

A integridade fica garantida pelo banco, mesmo fora da aplicação, e a exclusão é uma única operação. O JPA não carrega os registros para apagar um a um.

## Alternativas consideradas

- `cascade = REMOVE` no JPA — carrega as entidades em memória e depende da aplicação.
