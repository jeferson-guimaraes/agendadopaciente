# ADR-0011: Idioma do código

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

É preciso definir o idioma dos identificadores.

## Decisão

Domínio em português (`Especialidade`, `Registro`, `Usuario`), sufixos técnicos em inglês (`Controller`, `Service`, `Repository`, `Dto`). Tabelas e colunas em português e `snake_case`. Sem acentos em identificadores.

## Consequências

O domínio fica fiel ao negócio, e os padrões do Spring continuam reconhecíveis.

## Alternativas consideradas

- Tudo em inglês — mais internacional, porém mais distante do domínio.
