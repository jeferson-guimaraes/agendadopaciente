# ADR-0001: API REST pura

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

O projeto é para estudo de Spring Boot e precisa de uma forma de ser consumido.

## Decisão

O sistema é exclusivamente uma API REST com JSON, sem telas renderizadas no servidor. Os testes manuais são feitos pelo Swagger UI ou por clientes HTTP.

## Consequências

Foco total no backend. Um frontend separado pode ser criado no futuro consumindo a API.

## Alternativas consideradas

- API + Thymeleaf — mistura backend com telas.
- API + frontend separado desde o início — mais trabalho em paralelo.
