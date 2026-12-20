# Documentação — Agenda do Paciente

Índice da documentação do projeto. Diagramas em [Mermaid](https://mermaid.js.org/), renderizados
pelo GitHub.

| Pasta | Conteúdo |
|---|---|
| [requisitos/](requisitos/) | Visão geral, glossário e requisitos por módulo |
| [arquitetura/](arquitetura/) | Visão da arquitetura e [decisões (ADRs)](arquitetura/decisoes/) |
| [banco/](banco/) | Modelo entidade-relacionamento e dicionário de dados |
| [fluxos/](fluxos/) | Fluxogramas e diagramas de sequência |
| [api/](api/) | Contrato dos endpoints da API REST |

## Regras

- **Documentar antes de codar**: requisitos, modelo e contrato da API de uma feature são
  definidos e aprovados aqui antes da implementação.
- Itens ainda não decididos ficam marcados como **Em aberto**.
- Decisões de arquitetura viram um ADR novo em `arquitetura/decisoes/` (ver o
  [template](arquitetura/decisoes/0000-template.md)). ADRs aceitos não são reescritos: se a
  decisão mudar, cria-se um ADR novo que substitui o antigo.
