CREATE TABLE testdb.funcionarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255),
    cargo VARCHAR(255)
);

INSERT INTO testdb.funcionarios (nome, cargo) VALUES
('Edilva', 'Dev'),
('Joao', 'Analista');

