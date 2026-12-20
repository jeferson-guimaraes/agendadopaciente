# Requisitos — Especialidades

## Requisitos funcionais

| ID | Requisito |
|---|---|
| RF-ESP-01 | O usuário pode criar uma especialidade informando o nome. |
| RF-ESP-02 | O usuário pode listar as próprias especialidades. |
| RF-ESP-03 | O usuário pode alterar o nome de uma especialidade sua. |
| RF-ESP-04 | O usuário pode excluir uma especialidade sua. |

## Regras de negócio

| ID | Regra |
|---|---|
| RN-ESP-01 | O nome é livre, definido pelo usuário (não existe lista fixa). |
| RN-ESP-02 | Cada usuário vê e altera apenas as especialidades que ele mesmo criou. |
| RN-ESP-04 | O nome é **único por usuário**: um mesmo usuário não pode ter duas especialidades com o mesmo nome (usuários diferentes podem). |
| RN-ESP-05 | O nome é salvo sem espaços nas pontas, preservando maiúsculas/minúsculas para exibição. A unicidade **ignora maiúsculas/minúsculas**: "Dermatologista" e "dermatologista " são o mesmo nome. |
| RN-ESP-03 | Excluir uma especialidade exclui junto todos os seus registros (cascata no banco). |

## Em aberto

- Tamanho máximo do nome.
- Ordenação da listagem.
