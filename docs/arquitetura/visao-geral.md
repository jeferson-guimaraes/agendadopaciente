# Arquitetura — Visão geral

## Stack

Java 21 · Spring Boot 4.x · Spring Web MVC · Spring Data JPA · Bean Validation ·
Spring Security (JWT) · PostgreSQL · Flyway · SpringDoc OpenAPI · Lombok ·
JUnit 6 / Mockito / Testcontainers · Docker Compose

## Contexto

```mermaid
flowchart LR
    cliente[Cliente HTTP<br/>Swagger / Postman / futuro frontend]
    api[API Agenda do Paciente<br/>Spring Boot]
    db[(PostgreSQL)]
    cliente -- JSON + JWT --> api
    api -- JPA / Flyway --> db
```

## Camadas

```mermaid
flowchart TD
    c[Controller<br/>HTTP, validação de formato, DTOs] --> s[Service<br/>regras de negócio]
    s --> r[Repository<br/>Spring Data JPA]
    r --> db[(PostgreSQL)]
```

- **Controllers magros**: sem regra de negócio.
- **Service** é o padrão para regras de negócio; `Action` só para casos grandes, com aprovação.
- Controllers recebem e devolvem DTOs (`record`), nunca entidades.
- Erros tratados num `@RestControllerAdvice` central, respondendo em `ProblemDetail`.

## Pacotes (por feature)

```
com.codxtech.agendadopaciente
├── auth/
├── usuario/
├── especialidade/
├── registro/
└── shared/
```

## Decisões

Ver [decisoes/](decisoes/).
