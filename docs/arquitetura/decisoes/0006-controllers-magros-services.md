# ADR-0006: Controllers magros e regras nos services

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

É preciso definir onde ficam as regras de negócio.

## Decisão

Controllers só tratam HTTP: recebem DTOs, validam o formato, chamam um service e devolvem a resposta. Toda regra de negócio fica em **services**, que são o padrão. Uma `Action` (classe de caso de uso único) só é criada para regras grandes, com aprovação prévia. Controllers nunca expõem entidades JPA. O mapeamento entre entity e DTO é feito à mão.

## Consequências

As regras ficam testáveis sem HTTP, e as responsabilidades ficam claras.

## Alternativas consideradas

- Regras no controller — acopla negócio ao HTTP.
- MapStruct — menos didático para estudo.
