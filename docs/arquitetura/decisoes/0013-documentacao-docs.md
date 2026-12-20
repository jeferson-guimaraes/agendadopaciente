# ADR-0013: Documentação em docs/ com Mermaid e ADRs

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

O projeto deve estar pronto para crescer de forma padronizada.

## Decisão

A pasta `docs/` é organizada por tipo (requisitos, arquitetura, banco, fluxos, api). Os diagramas são feitos em Mermaid dentro do Markdown, e as decisões viram ADRs. Requisitos, modelo e contrato da API de uma feature são documentados e aprovados antes do código.

## Consequências

A documentação fica versionada junto com o código e com diffs legíveis, mas exige disciplina para mantê-la atualizada.

## Alternativas consideradas

- PlantUML ou draw.io — o GitHub não renderiza nativamente, ou os diffs ficam ilegíveis.
