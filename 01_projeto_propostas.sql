/* =====================================================
   PROJETO PORTFÓLIO - CONTROLE DE PROPOSTAS
   Autor: João Leite Neto
   Objetivo: Demonstrar uso de TABLE, SEQUENCE, PACKAGE,
             PROCEDURE e tratamento de exceções em PL/SQL
===================================================== */

-------------------------------------------------------
-- 1) TABELA
-------------------------------------------------------

CREATE TABLE propostas (
    id_proposta      NUMBER PRIMARY KEY,
    nome_cliente     VARCHAR2(100) NOT NULL,
    valor_proposta   NUMBER(10,2) NOT NULL,
    status_proposta  VARCHAR2(20) DEFAULT 'PENDENTE',
    data_criacao     DATE DEFAULT SYSDATE
);

-------------------------------------------------------
-- 2) SEQUENCE
-------------------------------------------------------

CREATE SEQUENCE seq_propostas
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-------------------------------------------------------
-- 3) PACKAGE SPECIFICATION
-------------------------------------------------------

CREATE OR REPLACE PACKAGE pkg_propostas AS

    PROCEDURE inserir_proposta (
        p_nome_cliente   VARCHAR2,
        p_valor_proposta NUMBER
    );

    PROCEDURE aprovar_proposta (
        p_id_proposta NUMBER
    );

END pkg_propostas;
/

-------------------------------------------------------
-- 4) PACKAGE BODY
-------------------------------------------------------

CREATE OR REPLACE PACKAGE BODY pkg_propostas AS

    PROCEDURE inserir_proposta (
        p_nome_cliente   VARCHAR2,
        p_valor_proposta NUMBER
    ) IS
    BEGIN
        INSERT INTO propostas (
            id_proposta,
            nome_cliente,
            valor_proposta,
            status_proposta
        )
        VALUES (
            seq_propostas.NEXTVAL,
            p_nome_cliente,
            p_valor_proposta,
            'PENDENTE'
        );

        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE_APPLICATION_ERROR(-20001, 'Erro ao inserir proposta.');
    END inserir_proposta;


    PROCEDURE aprovar_proposta (
        p_id_proposta NUMBER
    ) IS
        v_existe NUMBER;
    BEGIN

        SELECT COUNT(*)
        INTO v_existe
        FROM propostas
        WHERE id_proposta = p_id_proposta;

        IF v_existe = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'Proposta não encontrada.');
        END IF;

        UPDATE propostas
        SET status_proposta = 'APROVADA'
        WHERE id_proposta = p_id_proposta;

        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END aprovar_proposta;

END pkg_propostas;
/

-- =========================================
-- TESTES
-- =========================================

-- Inserindo propostas

BEGIN
    pkg_propostas.inserir_proposta('Maria Silva', 1500);
    pkg_propostas.inserir_proposta('João Souza', 2500);
END;
/

-- Aprovando proposta ID 1
BEGIN
    pkg_propostas.aprovar_proposta(1);
END;
/

-- Verificando resultado
SELECT * FROM propostas;
