# Agenda do Paciente

API REST para pessoas organizarem seu histórico médico. O usuário faz login,
cadastra **especialidades** (Gastroenterologista, Endocrinologista, Reumatologista...) e, dentro
de cada uma, cria **registros** com data, observação e médico (opcional). Um registro é
qualquer anotação datada: uma consulta, uma mudança de dose, um exame etc.

Projeto de **estudo de Java e Spring Boot**.

## Regras de trabalho (obrigatórias)

- **Toda decisão passa pelo usuário antes de ser implementada.** Isso inclui arquitetura,
  dependências novas, modelagem, nomes de endpoints e mudanças de configuração. Propor e
  explicar o porquê, e esperar aprovação.
- **Nunca** executar `git commit`, `git push`, `git pull` (nem variações) sem autorização
  explícita na conversa.
- É um projeto de estudo: ao implementar, explicar os conceitos de Java/Spring envolvidos e
  preferir código explícito a "mágica" quando isso ajudar no aprendizado.
- **TDD**: escrever o teste antes do código de produção (vermelho → verde → refatorar).
  Uma feature só está pronta com os testes passando.

## Documentação

A documentação fica em [docs/](docs/README.md): requisitos por módulo, arquitetura, decisões
(ADRs), modelo do banco, fluxos e contrato da API. Diagramas em **Mermaid**.

- **Documentar antes de codar**: requisitos, modelo do banco e contrato da API de uma feature
  são escritos e aprovados em `docs/` antes da implementação. Itens não decididos ficam
  marcados como **Em aberto**.
- Toda decisão de arquitetura nova vira um ADR em `docs/arquitetura/decisoes/` (ADRs aceitos
  não são reescritos; uma mudança gera um ADR novo que substitui o anterior).
- Ao implementar, manter `docs/` em sincronia com o código.

## Stack

- Java 21, Spring Boot 4.x (Maven, `./mvnw`)
- Spring Web MVC, Spring Data JPA, Bean Validation, Spring Security
- PostgreSQL + **Flyway** (migrações SQL versionadas; `spring.jpa.hibernate.ddl-auto=validate`)
- Autenticação **JWT stateless**: cadastro, login e access token com expiração; senhas em BCrypt.
  Refresh token fica para uma feature futura.
- SpringDoc OpenAPI (Swagger UI)
- Lombok
- Testes: JUnit 5, Mockito, Spring Boot Test, **Testcontainers** (Postgres real nos testes de integração)
- Docker: `docker compose` para o Postgres (e a app), `Dockerfile` multi-stage para a aplicação

## Arquitetura

- **Somente API REST** (sem telas). Um frontend pode consumir a API no futuro.
- **Pacotes por feature**, em `com.codxtech.agendadopaciente`:

```
auth/           login, cadastro, emissão/validação de JWT
usuario/        entidade Usuario e repositório
especialidade/  entity, controller, service, repository, dto/
registro/       entity, controller, service, repository, dto/
shared/         config (security, openapi), tratamento global de erros
```

- Camadas dentro de cada feature: `Controller` (HTTP) → `Service`/`Action` (regras de negócio) →
  `Repository` (Spring Data JPA).
- **Controllers magros**: só recebem a requisição, validam o formato (Bean Validation), chamam
  um service/action e devolvem a resposta. **Nenhuma regra de negócio em controller**: toda
  regra vai para services ou actions.
- **Service é o padrão** para regras de negócio. Uma `Action` (classe de caso de uso único, ex.:
  `ExcluirEspecialidadeAction`) só é criada quando a regra for grande o bastante para justificar
  uma classe própria, e sempre com aprovação prévia.
- Controllers recebem e devolvem **DTOs** (preferir `record`), nunca entidades JPA.
- Mapeamento entity ↔ DTO feito à mão (sem MapStruct).
- Erros tratados num `@RestControllerAdvice` central, com resposta padronizada (`ProblemDetail`).
- **Isolamento por usuário**: cada usuário só enxerga e altera as próprias especialidades e
  registros. O usuário vem sempre do token, nunca de parâmetros da requisição.

## Domínio (MVP)

- **Usuario**: credenciais de login.
- **Especialidade**: pertence a um usuário; funciona como categoria. Nome livre, definido pelo
  usuário (sem lista fixa). Cada usuário vê apenas as próprias especialidades.
- **Registro**: pertence a uma especialidade; campos `data` (só dia, `LocalDate`, obrigatório),
  `observacao` (obrigatória) e `medico` (texto livre, **opcional**).
- Excluir uma especialidade **exclui junto** todos os seus registros. A cascata fica **no banco**
  (`ON DELETE CASCADE` na FK, via migração Flyway), não no JPA.

Campos novos entram depois, por novas migrações.

## Convenções

- **Idioma**: domínio em português (`Especialidade`, `Registro`, `Usuario`), sufixos e termos
  técnicos em inglês (`Controller`, `Service`, `Repository`, `Dto`). Tabelas e colunas em
  português, `snake_case`. Sem acentos em identificadores.
- **Migrações Flyway**: `src/main/resources/db/migration/V{n}__descricao.sql`. Nunca alterar
  uma migração já commitada; criar uma nova.
- **Configuração**: segredos (senha do banco, chave do JWT) vêm de variáveis de ambiente,
  nunca commitados.

## Git

- **Git flow** (AVH): `main` (produção), `develop` (integração), prefixos `feature/`,
  `bugfix/`, `release/`, `hotfix/`, `support/`, tags `v` (ex.: `v0.1.0`).
- Todo trabalho nasce de `git flow feature start <nome>` a partir de `develop`.
- **Mensagens de commit em português**, sem prefixo de tipo (a branch já indica se é feature,
  bugfix ou hotfix). Frase curta no imperativo, ex.: `Cria cadastro de especialidades`.

## Comandos

```bash
./mvnw spring-boot:run      # roda a aplicação
./mvnw test                 # roda os testes
docker compose up -d        # sobe o Postgres
```
