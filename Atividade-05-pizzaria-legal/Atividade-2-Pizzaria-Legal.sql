CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL, -- Ex: Salgada, Doce, Vegana
    tamanho VARCHAR(20) NOT NULL, -- Ex: Broto, Média, Grande
    fatia_padrao INT -- Adição simples: Quantas fatias vem por padrão
);

CREATE TABLE tb_pizzas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ingredientes TEXT NOT NULL,
    preco DECIMAL(6, 2) NOT NULL,
    borda_recheada BOOLEAN, -- Adição simples: 1 pra sim, 0 pra não
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, tamanho, fatia_padrao) VALUES
('Salgada Tradicional', 'Grande', 8),
('Salgada Premium', 'Grande', 8),
('Doce', 'Média', 6),
('Vegana', 'Média', 6),
('Salgada Tradicional', 'Broto', 4);

INSERT INTO tb_pizzas (nome, ingredientes, preco, borda_recheada, categoria_id) VALUES
('Mussarela', 'Queijo e orégano', 40.00, 0, 1),
('Calabresa', 'Calabresa e cebola', 42.00, 1, 1),
('Marguerita', 'Mussarela, tomate e manjericão', 48.00, 0, 1),
('Pepperoni Especial', 'Pepperoni, cream cheese e pimenta', 75.00, 1, 2),
('Chocolate com Morango', 'Chocolate ao leite e morangos', 55.00, 0, 3),
('Romeu e Julieta', 'Goiabada e queijo minas', 52.00, 0, 3),
('Shimeji', 'Shimeji refogado no shoyu e alho', 85.00, 0, 4),
('Frango com Catupiry', 'Frango desfiado e catupiry', 35.00, 1, 5);

SELECT * FROM tb_pizzas WHERE preco > 45.00;
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;
SELECT * FROM tb_pizzas WHERE nome LIKE '%m%';
SELECT * FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;
SELECT * FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id WHERE tb_categorias.tipo = 'Doce';