CREATE DATABASE db_rh;
USE db_rh;

CREATE TABLE tb_colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    data_admissao DATE,
    departamento VARCHAR(50),
    salario DECIMAL(10, 2) NOT NULL
);

INSERT INTO tb_colaboradores (nome, cargo, data_admissao, departamento, salario) VALUES
('Carlos Silva', 'Desenvolvedor Junior', '2023-01-15', 'Tecnologia', 3500.00),
('Mariana Souza', 'Assistente de RH', '2022-05-10', 'Recursos Humanos', 1800.00),
('Roberto Alves', 'Analista de Sistemas', '2021-08-22', 'Tecnologia', 4200.00),
('Aline Costa', 'Estagiária', '2024-02-01', 'Marketing', 1200.00),
('Fernando Pereira', 'Gerente de Projetos', '2019-11-05', 'Operações', 8500.00);

SELECT * FROM tb_colaboradores;
SELECT * FROM tb_colaboradores WHERE salario > 2000.00;
SELECT * FROM tb_colaboradores WHERE salario < 2000.00;

UPDATE tb_colaboradores SET salario = 1950.00 WHERE id = 2;