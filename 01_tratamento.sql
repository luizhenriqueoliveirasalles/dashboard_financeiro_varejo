-- 01_tratamento.sql
-- Objetivo: remover lançamentos duplicados e preparar a base para análise
-- Dados fictícios

USE PortfolioVarejo;
GO

-- 1. Identifica documentos duplicados (esperado: 15)
SELECT documento, COUNT(*) AS qtd
FROM dbo.fato_lancamento
GROUP BY documento
HAVING COUNT(*) > 1;
GO

-- 2. View tratada: mantém uma linha por documento
CREATE OR ALTER VIEW dbo.vw_lancamento AS
WITH numerado AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY documento
               ORDER BY id_lancamento
           ) AS rn
    FROM dbo.fato_lancamento
)
SELECT
    n.id_lancamento,
    n.documento,
    n.data_competencia,
    n.data_vencimento,
    n.data_pagamento,
    n.id_loja,
    n.id_conta,
    n.valor,
    n.valor * c.sinal AS valor_com_sinal,
    CASE WHEN n.data_pagamento IS NULL
         THEN 'Em aberto' ELSE 'Liquidado' END AS situacao
FROM numerado AS n
JOIN dbo.dim_conta AS c ON c.id_conta = n.id_conta
WHERE n.rn = 1;
GO

-- 3. Conferência (esperado: 8.435 e 8.420)
SELECT
    (SELECT COUNT(*) FROM dbo.fato_lancamento) AS linhas_original,
    (SELECT COUNT(*) FROM dbo.vw_lancamento)   AS linhas_tratada;
GO