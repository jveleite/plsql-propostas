#  Projeto PL/SQL – Sistema de Controle de Propostas

##  Objetivo

Projeto desenvolvido para demonstrar conhecimentos em SQL e PL/SQL utilizando Oracle Database.

O sistema simula o controle de propostas comerciais com:

- Cadastro de propostas
- Aprovação de propostas
- Validação de regras de negócio
- Auditoria de alterações
- Organização em PACKAGE

---

##  Tecnologias Utilizadas

- Oracle Database XE
- PL/SQL
- SQL Developer
- Git & GitHub

---

##  Estrutura do Projeto

O projeto contém:

- CREATE TABLE
- CREATE SEQUENCE
- PACKAGE (Specification)
- PACKAGE BODY
- Procedures com validações
- Tratamento de exceções
- Controle de transações (COMMIT / ROLLBACK)

---

##  Regras de Negócio Implementadas

- Proposta só pode ser aprovada se existir
- Validação de status antes da aprovação
- Tratamento de erros com RAISE_APPLICATION_ERROR
- Controle de ID automático com SEQUENCE

---

##  Como Executar

1. Executar o script `01_projeto_propostas.sql`
2. Executar os blocos de teste ao final do arquivo
3. Consultar a tabela:

```sql
SELECT * FROM propostas;
