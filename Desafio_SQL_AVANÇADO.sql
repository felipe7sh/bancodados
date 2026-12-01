-- Desafio 1 View
-- Etapa 1
CREATE DATABASE TechStore;
USE TechStore;
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    estoque INT
);

-- Etapa 2
INSERT INTO produtos (nome, preco, estoque)
VALUES
('Notebook', 3500.00, 10),
('Mouse', 50.00, 0),
('Teclado', 120.00, 15),
('Monitor', 900.00, 5),
('Impressora', 750.00, 0);

-- Etapa 3
CREATE VIEW vw_produtos_disponiveis AS
SELECT nome, preco, estoque
FROM produtos
WHERE estoque > 0;

-- Etapa 4
SELECT * FROM vw_produtos_disponiveis;

-- Desafio Aluno
-- 1
CREATE VIEW vw_produtos_caros AS
SELECT nome, preco, estoque
FROM produtos
WHERE preco > 500;

-- 2
SELECT * FROM vw_produtos_caros;

-- 3
CREATE VIEW vw_estoque_baixo AS
SELECT nome, preco, estoque
FROM produtos
WHERE estoque >= 5;

-- ----------------------------------------------------------------------------------------------------------------------------------------------------------
-- Desafio 2 Procedure
-- Etapa 1
DELIMITER // 
CREATE PROCEDURE consultar_produtos()
BEGIN
	SELECT * FROM produtos;
END //
DELIMITER;

-- Etapa 2
Call consultar_produtos();

-- Etapa 3
DELIMITER //
CREATE PROCEDURE consultar_produto_id(
    IN codigo INT)
BEGIN
    SELECT *
    FROM produtos
    WHERE id = codigo;
END //
DELIMITER ;

-- Etapa 4
CALL consultar_produto_id(1);

-- Desafio Aluno
-- 1
DELIMITER //
CREATE PROCEDURE listar_produtos()
BEGIN
    SELECT *
    FROM produtos;
END //
DELIMITER ;

-- 2
DELIMITER //
CREATE PROCEDURE consultar_preco(
    IN codigo INT)
BEGIN
    SELECT nome, preco
    FROM produtos
    WHERE id = codigo;
END //
DELIMITER ;

-- 3
CALL listar_produtos();
CALL consultar_preco(1);

-- ----------------------------------------------------------------------------------------------------------------------------------------------------------

-- Desafio 3 TRIGGER
-- Etapa 1
CREATE TABLE historico_produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mensagem VARCHAR(200),
    data_registro DATETIME
);

-- Etapa 2
DELIMITER //
CREATE TRIGGER trg_novo_produto
AFTER INSERT ON produtos
FOR EACH ROW
BEGIN
    INSERT INTO historico_produtos
    (mensagem, data_registro)
    VALUES (
        CONCAT('Novo produto cadastrado: ', NEW.nome),
        NOW()
    );
END //
DELIMITER ;

-- Etapa 3
INSERT INTO produtos (nome, preco, estoque) VALUES 
('Webcam', 180.00, 8);

-- Etapa 4
SELECT * FROM historico_produtos;

-- Desafio Aluno
-- 1
INSERT INTO produtos (nome, preco, estoque) VALUES 
('Microfone Gamer', 250.00, 15),
('Fone Gamer', 120.00, 20);

-- 2
SELECT * FROM historico_produtos;

-- ----------------------------------------------------------------------------------------------------------------------------------------------------------
-- Desafio 4 Event
-- Etapa 1
SHOW VARIABLES LIKE 'event_scheduler';
SET GLOBAL event_scheduler = ON;

-- Etapa 2
CREATE TABLE relatorio_estoque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    quantidade_sem_estoque INT,
    data_verificacao DATETIME
);

-- Etapa 3
CREATE EVENT ev_verificar_estoque
ON SCHEDULE EVERY 1 MINUTE
DO
INSERT INTO relatorio_estoque (quantidade_sem_estoque, data_verificacao)
SELECT COUNT(*), NOW()
FROM produtos
WHERE estoque = 0;

-- Etapa 4
SELECT * FROM relatorio_estoque;

-- Etapa 5
DROP EVENT ev_verificar_estoque;

-- Desafio Aluno
-- 1
INSERT INTO produtos (nome, preco, estoque) VALUES 
('Cadeira Ergonomica', 250.00, 0);

-- 3
SELECT * FROM relatorio_estoque;

-- 4
UPDATE produtos 
SET estoque = 15 
WHERE id = 9;

-- 5
SELECT * FROM relatorio_estoque;
