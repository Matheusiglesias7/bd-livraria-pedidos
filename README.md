# Sistema de Banco de Dados – Livraria

Este repositório contém a modelagem e o script SQL referentes ao banco de dados de um sistema de pedidos para uma livraria.

## Estrutura do Banco de Dados

O sistema é composto por três tabelas relacionais:

### 1. livros
- id_livro (PK)
- titulo
- autor
- preco
- estoque
- ativo

### 2. pedidos
- id_pedido (PK)
- nome_cliente
- data_pedido
- status

### 3. itens_pedido
- id_item (PK)
- id_pedido (FK)
- id_livro (FK)
- quantidade
- preco_unitario

## Conteúdo do Repositório
- `script_livraria.sql` — criação das tabelas e inserção de dados.

## Objetivo
Atividade prática da disciplina, integrando modelagem de banco de dados e controle de versão utilizando Git e GitHub.

## Como Executar
1. Importar o arquivo SQL em um SGBD MySQL/MariaDB.
2. Verificar a criação das tabelas.
3. Conferir os registros inseridos.

## Autor
Nome do estudante – UFMS Digital
