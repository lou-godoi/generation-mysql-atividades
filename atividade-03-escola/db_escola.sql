CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE tb_estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    turma VARCHAR(20),
    data_nascimento DATE,
    nome_responsavel VARCHAR(100),
    nota DECIMAL(4, 2) NOT NULL
);

INSERT INTO tb_estudantes (nome, turma, data_nascimento, nome_responsavel, nota) VALUES
('Lucas Lima', '8A', '2013-04-12', 'Roberto Lima', 8.5),
('Juliana Alves', '8A', '2013-07-25', 'Fernanda Alves', 6.0),
('Marcos Silva', '9B', '2012-02-10', 'Carlos Silva', 9.2),
('Beatriz Costa', '9B', '2012-11-05', 'Aline Costa', 5.5),
('Felipe Rocha', '7C', '2014-08-18', 'Paulo Rocha', 7.5),
('Camila Mendes', '7C', '2014-01-30', 'Sandra Mendes', 8.0),
('Diego Freitas', '1A', '2011-05-22', 'Mariana Freitas', 4.5),
('Sofia Nogueira', '1A', '2011-12-14', 'Ricardo Nogueira', 9.8);

SELECT * FROM tb_estudantes WHERE nota > 7.0;
SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes SET nota = 6.5 WHERE id = 2;