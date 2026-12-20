# ADR-0010: Git flow e padrão de commits

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

É preciso definir o fluxo de branches e o padrão das mensagens de commit.

## Decisão

Git flow (AVH) com `main`, `develop` e os prefixos `feature/`, `bugfix/`, `release/`, `hotfix/` e `support/`, com tags prefixadas por `v`. Mensagens de commit em português, sem prefixo de tipo (a branch já indica o tipo), em frase curta no imperativo.

## Consequências

O histórico fica legível em português, e o tipo da mudança é lido pela branch.

## Alternativas consideradas

- Conventional Commits — redundante com os prefixos do git flow.
