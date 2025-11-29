CREATE DATABASE IF NOT EXISTS livraria_db;
USE livraria_db;

CREATE TABLE livros (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL,
    data_pedido DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE itens_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_livro INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_itens_pedido_pedidos
        FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
    CONSTRAINT fk_itens_pedido_livros
        FOREIGN KEY (id_livro) REFERENCES livros (id_livro)
);

INSERT INTO livros (titulo, autor, preco, estoque, ativo) VALUES
('Introdução à Programação em Python', 'Maria Oliveira', 89.90, 15, TRUE),
('Banco de Dados Relacionais', 'João Santos', 120.00, 8, TRUE),
('Desenvolvimento Web Moderno', 'Ana Souza', 99.50, 20, TRUE);

INSERT INTO pedidos (nome_cliente, data_pedido, status) VALUES
('Carlos Lima', '2025-02-10 09:30:00', 'CONCLUIDO'),
('Fernanda Alves', '2025-02-10 10:10:00', 'ABERTO'),
('Roberto Silva', '2025-02-10 11:45:00', 'CONCLUIDO');

INSERT INTO itens_pedido (id_pedido, id_livro, quantidade, preco_unitario) VALUES
(1, 1, 1, 89.90),
(1, 3, 1, 99.50),
(2, 2, 1, 120.00),
(3, 1, 2, 89.90),
(3, 2, 1, 120.00);
