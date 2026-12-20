# Requisitos — Autenticação

## Requisitos funcionais

| ID | Requisito |
|---|---|
| RF-AUTH-01 | O visitante pode se cadastrar como usuário. |
| RF-AUTH-02 | O usuário pode fazer login e recebe um access token (JWT). |
| RF-AUTH-03 | Todas as rotas, exceto cadastro, login e documentação da API, exigem token válido. |

## Regras de negócio

| ID | Regra |
|---|---|
| RN-AUTH-01 | A senha é armazenada com hash BCrypt, nunca em texto puro. |
| RN-AUTH-02 | O token tem tempo de expiração. |
| RN-AUTH-03 | O usuário autenticado é identificado sempre pelo token, nunca por parâmetros da requisição. |
| RN-AUTH-04 | O login é feito por **e-mail** e senha. O e-mail é único no sistema. |
| RN-AUTH-05 | O e-mail é normalizado (espaços nas pontas removidos e tudo em minúsculas) no cadastro e no login: `Joao@X.com` e `joao@x.com` são o mesmo usuário. |

## Requisitos não funcionais

| ID | Requisito |
|---|---|
| RNF-AUTH-01 | Autenticação stateless (sem sessão no servidor). |
| RNF-AUTH-02 | A chave de assinatura do JWT vem de variável de ambiente. |

## Em aberto

- Campos do cadastro além de e-mail e senha (nome?).
- Regras de senha (tamanho mínimo, complexidade).
- Tempo de expiração do token.
- Algoritmo de assinatura do JWT (chave simétrica HS256 ou par de chaves RS256).
