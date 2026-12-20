# ADR-0005: Pacotes organizados por feature

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

É preciso definir a organização do código Java.

## Decisão

Organizar por feature (`auth/`, `usuario/`, `especialidade/`, `registro/`, `shared/`), cada uma com controller, service, repository e dto.

## Consequências

Tudo de um domínio fica junto, o que escala melhor. Difere da organização por camada, comum em tutoriais.

## Alternativas consideradas

- Por camada (controller/, service/...) — arquivos de um domínio ficam espalhados.
