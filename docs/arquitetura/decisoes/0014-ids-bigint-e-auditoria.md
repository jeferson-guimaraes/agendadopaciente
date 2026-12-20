# ADR-0014: IDs bigint e colunas de auditoria

- **Status**: Aceito
- **Data**: 2026-12-20

## Contexto

É preciso definir o tipo das chaves primárias e se as tabelas guardam quando cada linha foi
criada e alterada.

## Decisão

- Chaves primárias `bigint` geradas por identity do PostgreSQL.
- Todas as tabelas têm `criado_em` e `atualizado_em`, preenchidas pelo Spring Data Auditing
  (`@CreatedDate` / `@LastModifiedDate`).

## Consequências

- IDs compactos, legíveis e com índices eficientes. A previsibilidade dos IDs é mitigada pelo
  isolamento por usuário: acessar um ID de outro usuário retorna 404.
- O histórico de criação/alteração fica disponível desde o início, separado da `data`
  informada pelo usuário no registro.

## Alternativas consideradas

- `uuid` — não previsível, mas maior, ilegível na depuração e desnecessário para o volume do projeto.
- Sem auditoria — perderia um histórico que não pode ser recuperado depois.
