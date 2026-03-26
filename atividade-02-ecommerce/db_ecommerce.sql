CREATE DATABASE db_ecommerce;
USE db_ecommerce;

CREATE TABLE tb_produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    categoria VARCHAR(50),
    quantidade_estoque INT,
    preco DECIMAL(10, 2) NOT NULL
);

INSERT INTO tb_produtos (nome, descricao, categoria, quantidade_estoque, preco) VALUES
('Notebook', 'Notebook 16GB RAM', 'Informática', 15, 4500.00),
('Mouse', 'Mouse sem fio', 'Acessórios', 50, 120.00),
('Teclado', 'Teclado mecânico', 'Acessórios', 30, 350.00),
('Monitor', 'Monitor 24 polegadas', 'Informática', 20, 800.00),
('Cadeira', 'Cadeira ergonômica', 'Móveis', 10, 650.00),
('Fone de Ouvido', 'Fone Bluetooth', 'Áudio', 40, 250.00),
('Webcam', 'Webcam Full HD', 'Acessórios', 25, 300.00),
('Mochila', 'Mochila para notebook', 'Acessórios', 35, 180.00);

SELECT * FROM tb_produtos;
SELECT * FROM tb_produtos WHERE preco > 500.00;
SELECT * FROM tb_produtos WHERE preco < 500.00;

UPDATE tb_produtos SET preco = 320.00 WHERE id = 7;