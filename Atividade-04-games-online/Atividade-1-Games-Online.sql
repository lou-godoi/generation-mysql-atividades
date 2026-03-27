CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

-- Tabela 1 (Lado "1" do diagrama)
CREATE TABLE tb_classes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(50) NOT NULL,
    tipo_combate VARCHAR(50) NOT NULL, -- Ex: Corpo a corpo, Distância, Magia
    dificuldade VARCHAR(20) -- Adição simples: Fácil, Médio, Difícil
);

-- Tabela N (Lado "N" do diagrama)
CREATE TABLE tb_personagens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    raça VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    classe_id INT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome_classe, tipo_combate, dificuldade) VALUES
('Cavaleiro', 'Corpo a corpo', 'Fácil'),
('Piromante', 'Magia Mista', 'Médio'),
('Assassino', 'Corpo a corpo/Furtivo', 'Difícil'),
('Mago', 'Magia', 'Difícil'),
('Arqueiro', 'Distância', 'Médio');

INSERT INTO tb_personagens (nome, raça, poder_ataque, poder_defesa, classe_id) VALUES
('Solaire', 'Humano', 2500, 3000, 1),
('Quelana', 'Humano', 3500, 800, 2),
('Dovahkiin', 'Nord', 2800, 2200, 1),
('Ezio', 'Humano', 1500, 1100, 3),
('Legolas', 'Elfo', 2100, 1050, 5),
('Gwyn', 'Deus', 5000, 4000, 1),
('Logan', 'Humano', 4000, 500, 4),
('Faramir', 'Humano', 1800, 1500, 5);

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;
SELECT * FROM tb_personagens WHERE nome LIKE '%c%';
SELECT * FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;
SELECT * FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id WHERE tb_classes.nome_classe = 'Arqueiro';