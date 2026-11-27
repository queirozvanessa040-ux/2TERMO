-- Active: 1794486064786@@127.0.0.1@3308@smartcoffee_procedures_vanessa

USE smartcoffee_functions_triggers;

-- ATIVIDADE AMPLIADA - AULAS 14 E 15
-- Aluno: Vanessa Queiroz da Silva
-- Turma: 2DEVIS

-- 1. Function calcular_total_item
DELIMITER $$
CREATE FUNCTION calcular_totalidade_de_item (p_preco DECIMAL(10,2), p_quantidade INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$
DELIMITER;

-- 2. Function classificar_fidelidade

DELIMITER $$
CREATE FUNCTION classificação_de_fidelidade(p_pontos INT)
RETURNS varchar(20)
DETERMINISTIC
BEGIN
    IF p_pontos >= 500 THEN
        RETURN 'OURO';
    ELSEIF p_pontos >= 200 THEN
        RETURN 'PRATA';
    ELSE
        RETURN 'BRONZE';
    END IF;
END $$
DELIMITER ;

-- 3. Function calcular_desconto

DELIMITER $$
CREATE FUNCTION calcular_os_descontos (
    p_valor DECIMAL(10,2), 
    p_pontos INT)
RETURNS DECIMAL(10,2) DETERMINISTIC
BEGIN
    DECLARE v_percentual DECIMAL (5,2);
    IF p_pontos >= 500 THEN
        SET v_percentual = 0.10;
    ELSEIF p_pontos >= 200 THEN
        SET v_percentual = 0.05;
    ELSE
        SET v_percentual = 0;
    END IF;
    RETURN p_valor * v_percentual;
END $$
DELIMITER ;

-- 4. Function situacao_estoque
DELIMITER $$
CREATE FUNCTION situacao_do_estoque (p_quantidade INT) 
RETURNS INT 
DETERMINISTIC 
BEGIN 
    RETURN p_quantidade;
END $$
DELIMITER ;


-- 5. Testar todas em SELECT
SELECT preco, quantidade
FROM 

SELECT

SELECT

SELECT

-- 6. Criar auditoria_preco
DELIMITER $$
CREATE FUNCTION auditoria_preco (p_preco DECIMAL(10,2))
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
    IF p_preco <= 10.00 THEN
        RETURN 'PREÇO ECONÔMICO';
    ELSEIF p_preco <= 15.00 THEN
        RETURN 'PREÇO PADRÃO';
    ELSE
        RETURN 'PREÇO PREMIUM';
    END IF;
END $$
DELIMITER ;


-- 7. Trigger AFTER UPDATE de preço

CREATE TRIGGER TRG_ESTOQUE_CONTINUAR_UPDATE
BEFORE UPDATE ON ESTOQUE
FOR EACH ROW
BEGIN
    IF NEW.QUANTIDADE < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ESTOQUE NÃO PODE FICAR NEGATIVO';
    END IF;
END $$

DELIMITER ;

-- 8. Trigger BEFORE UPDATE impedindo estoque negativo

CREATE TRIGGER TR_BEFORE_UPDATE
BEFORE UPDATE ON ESTOQUE
FOR EACH ROW
BEGIN
    IF NEW.QUANTIDADE < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ESTOQUE NÃO PODE FICAR NEGATIVO';
    END IF;
END $$

DELIMITER ;

-- 9. Criar log_exclusao_produto
CREATE TABLE LOG_EXCLUSAO_DE_PRODUTOS
(
    ID_LOG INT AUTO_INCREMENT,
    ID_PRODUTO INT,
    NOME_PRODUTO VARCHAR(120),
    EXCLUIDO_EM DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_ID_LOG PRIMARY KEY (ID_LOG)
);

-- 10. Trigger AFTER DELETE

DELIMITER $$
CREATE TRIGGER TRG_PRODUTO_PARA_AFTER_DELETE
AFTER DELETE ON PRODUTO
FOR EACH ROW
BEGIN
    INSERT INTO LOG_EXCLUSÃO_PRODUTO(ID_PRODUTO, NOME_PRODUTO)
    VALUES (OLD.ID_PRODUTO, OLD.NOME);
END $$
DELIMITER ;

-- 11. Demonstrar operação bloqueada

-- 12. Demonstrar histórico gerado automaticamente

-- 13. SHOW TRIGGERS
SHOW TRIGGERS;

-- 14. SHOW CREATE TRIGGER

-- 15. Explique: Function x Procedure x View x Trigger

-- 16. Cite 3 regras em que CHECK/UNIQUE/FK seriam melhores que Trigger

-- DESAFIO: crie uma automação própria e justifique a escolha do recurso.
