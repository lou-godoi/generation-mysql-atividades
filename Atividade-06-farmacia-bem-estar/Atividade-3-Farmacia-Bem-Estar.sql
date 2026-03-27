CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    secao VARCHAR(50) NOT NULL, -- Ex: Medicamentos, Cosméticos, Higiene
    corredor INT, -- Adição simples: Onde achar o produto
    exige_receita BOOLEAN -- Adição simples: 1 pra sim, 0 pra não
);

CREATE TABLE tb_produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    fabricante VARCHAR(50),
    estoque INT NOT NULL,
    preco DECIMAL(6, 2) NOT NULL,
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (secao, corredor, exige_receita) VALUES
('Medicamentos', 1, 0),
('Medicamentos Controlados', 2, 1),
('Cosméticos', 5, 0),
('Higiene Pessoal', 4, 0),
('Suplementos', 3, 0);

INSERT INTO tb_produtos (nome, fabricante, estoque, preco, categoria_id) VALUES
('Dipirona', 'Medley', 150, 8.50, 1),
('Creme Hidratante Corporal', 'Cerave', 30, 85.00, 3),
('Sabonete Líquido', 'Protex', 80, 12.00, 4),
('Whey Protein', 'Max Titanium', 20, 120.00, 5),
('Clonazepam', 'Roche', 45, 35.00, 2),
('Vitamina C', 'Targifor', 60, 45.00, 5),
('Shampoo Anticaspa', 'Clear', 55, 22.00, 4),
('Protetor Solar Facial', 'La Roche-Posay', 25, 95.00, 3);

SELECT * FROM tb_produtos WHERE preco > 50.00;
SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;
SELECT * FROM tb_produtos WHERE nome LIKE '%c%';
SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;
SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id WHERE tb_categorias.secao = 'Cosméticos';