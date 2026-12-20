# Requisitos — Registros

## Requisitos funcionais

| ID | Requisito |
|---|---|
| RF-REG-01 | O usuário pode criar um registro dentro de uma especialidade sua. |
| RF-REG-02 | O usuário pode listar os registros de uma especialidade sua. |
| RF-REG-03 | O usuário pode alterar um registro seu. |
| RF-REG-04 | O usuário pode excluir um registro seu. |

## Campos

| Campo | Tipo | Obrigatório | Observação |
|---|---|---|---|
| data | data (sem hora) | Sim | Data do acontecimento. |
| observacao | texto | Sim | Descrição livre. |
| medico | texto | Não | Nome do médico, quando houver. |

## Regras de negócio

| ID | Regra |
|---|---|
| RN-REG-01 | Todo registro pertence a uma especialidade. |
| RN-REG-02 | O usuário só acessa registros de especialidades que são dele. |
| RN-REG-03 | Não há validação de datas: datas passadas e futuras são aceitas. O controle fica a cargo do usuário. |

## Em aberto

- Tamanho máximo de `observacao` e `medico`.
- Ordenação da listagem (data mais recente primeiro?) e paginação.
- Um registro pode ser movido para outra especialidade?
