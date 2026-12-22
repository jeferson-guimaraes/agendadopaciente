# Agenda do Paciente

API REST para organizar o histórico médico pessoal. O usuário cria **especialidades**
(Dermatologista, Endocrinologista, Reumatologista...) e, dentro de cada uma, **registros** com
data, observação e médico (opcional): uma consulta, uma mudança de dose, um exame etc.

Projeto de estudo de Java e Spring Boot.

> Em desenvolvimento: a estrutura técnica está pronta e os módulos (autenticação,
> especialidades e registros) ainda serão implementados.

## Stack

Java 21 · Spring Boot 4 · Spring Data JPA · PostgreSQL 18 · Flyway · SpringDoc OpenAPI ·
JUnit 6 · Testcontainers · Docker Compose

## Pré-requisitos

- **Java 21**
- **Docker** com Docker Compose

O Maven não precisa ser instalado: o projeto usa o Maven Wrapper (`./mvnw`).

Se o Java padrão da máquina não for o 21, aponte o `JAVA_HOME` para ele só nos comandos do
projeto (o caminho abaixo é um exemplo no Ubuntu):

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64 ./mvnw test
```

## Configuração

Crie o arquivo `.env` a partir do modelo e defina uma senha para o banco:

```bash
cp .env.example .env
```

| Variável | Descrição | Padrão |
|---|---|---|
| `DB_NAME` | Nome do banco | `agendadopaciente` |
| `DB_USER` | Usuário do banco | `agendadopaciente` |
| `DB_PASSWORD` | Senha do banco | (obrigatória) |
| `DB_PORT` | Porta do banco na máquina | `5432` |
| `APP_PORT` | Porta da aplicação no Docker Compose | `8080` |

O `.env` não é versionado. A aplicação e o Docker Compose leem o mesmo arquivo.

## Como rodar

### Desenvolvimento (banco no Docker, aplicação local)

```bash
docker compose up -d          # sobe o PostgreSQL
./mvnw spring-boot:run        # sobe a aplicação em http://localhost:8080
```

### Tudo no Docker

```bash
docker compose --profile app up -d --build
```

### Comandos úteis

```bash
docker compose ps             # estado dos containers
docker compose logs -f        # logs
docker compose down           # para os containers (os dados do banco são mantidos)
```

> ⚠️ `docker compose down -v` apaga também o volume do banco, ou seja, **todos os dados**.

## Testes

```bash
./mvnw test
```

Os testes de integração usam o Testcontainers, que sobe um PostgreSQL temporário em Docker. O
Docker precisa estar rodando, mas o banco de desenvolvimento não é usado nem alterado.

## Documentação da API

Com a aplicação rodando, a documentação interativa (Swagger UI) fica em:

http://localhost:8080/swagger-ui/index.html

## Documentação do projeto

Requisitos, arquitetura, decisões (ADRs), modelo do banco e fluxos ficam em [docs/](docs/README.md).

## Fluxo de trabalho

O projeto usa **git flow**: o desenvolvimento acontece em branches `feature/*` criadas a partir
da `develop`, e as versões são publicadas na `main`.
