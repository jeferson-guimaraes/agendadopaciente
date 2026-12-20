# ADR-0002: Autenticação JWT stateless

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

O sistema precisa de login, e cada usuário só pode acessar os próprios dados.

## Decisão

Autenticação stateless com JWT via Spring Security. O MVP tem cadastro, login e um access token com expiração. Senhas com BCrypt. Refresh token fica para uma feature futura.

## Consequências

É o padrão para APIs REST e não guarda sessão no servidor. Sem refresh token, o usuário precisa fazer login de novo quando o token expira.

## Alternativas consideradas

- Sessão + cookie — menos comum em APIs REST.
- OAuth2 com provedor externo — esconde boa parte do aprendizado de segurança.
