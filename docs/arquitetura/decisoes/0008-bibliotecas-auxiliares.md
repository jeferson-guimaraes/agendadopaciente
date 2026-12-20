# ADR-0008: Bibliotecas auxiliares

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

Avaliar bibliotecas que reduzem trabalho ou melhoram os testes.

## Decisão

Adotar SpringDoc OpenAPI (Swagger UI), Lombok e Testcontainers. Não adotar MapStruct.

## Consequências

Documentação interativa da API, menos código repetitivo e testes de integração com Postgres real. O Lombok exige atenção ao uso em entidades JPA.

## Alternativas consideradas

- MapStruct — o mapeamento à mão é mais didático.
