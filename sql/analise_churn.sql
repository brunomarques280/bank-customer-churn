-- ============================================================
-- PROJETO: BANK CUSTOMER CHURN
-- TABELA: Bank_Churn
-- TOTAL: 16 consultas de análise exploratória
-- BANCO: SQLite
--
-- Observações:
--   churn = 1: cliente cancelou
--   churn = 0: cliente permaneceu
--   is_active_member = 1: cliente ativo
--   is_active_member = 0: cliente inativo
--
-- Cada SELECT abaixo é uma consulta independente e retorna
-- seu próprio conjunto de resultados.
-- ============================================================


-- 01. TAXA GERAL DE CHURN

SELECT
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn;


-- 02. CHURN POR PAÍS

SELECT
    geography,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY geography;


-- 03. CHURN POR GÊNERO

SELECT
    gender,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY gender;


-- 04. CHURN POR FAIXA ETÁRIA

SELECT
    CASE
        WHEN age <= 30 THEN 'Até 30'
        WHEN age <= 40 THEN '31 a 40'
        WHEN age <= 50 THEN '41 a 50'
        ELSE 'Mais de 50'
    END AS faixa_etaria,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY faixa_etaria;


-- 05. CHURN POR NÚMERO DE PRODUTOS

SELECT
    num_of_products,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY num_of_products
ORDER BY num_of_products;


-- 06. CHURN POR STATUS DE ATIVIDADE

SELECT
    is_active_member,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY is_active_member;


-- 07. MÉDIAS DAS CARACTERÍSTICAS POR STATUS DE CHURN

SELECT
    churn,
    ROUND(AVG(age), 2) AS media_idade,
    ROUND(AVG(tenure), 2) AS media_tenure,
    ROUND(AVG(balance), 2) AS media_saldo,
    ROUND(AVG(creditscore), 2) AS media_credit_score,
    ROUND(AVG(estimated_salary), 2) AS media_salario
FROM Bank_Churn
GROUP BY churn
ORDER BY churn;


-- 08. CHURN POR PAÍS E GÊNERO

SELECT
    geography,
    gender,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY geography, gender
ORDER BY geography, gender;


-- 09. CHURN POR CLASSIFICAÇÃO DE SALDO

SELECT
    CASE
        WHEN balance = 0 THEN 'Saldo zero'
        ELSE 'Saldo positivo'
    END AS class_saldo,
    COUNT(customerid) AS qtd_clientes,
    SUM(churn) AS qtd_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY class_saldo;


-- 10. CHURN POR TEMPO DE RELACIONAMENTO (TENURE)

SELECT
    tenure,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY tenure
ORDER BY tenure;


-- 11. TENURE COM CHURN ACIMA DA MÉDIA GERAL
-- Comparação usando a taxa geral fixa de 20,37% desta base.

SELECT
    tenure,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY tenure
HAVING taxa_churn > 20.37
ORDER BY tenure;


-- 12. TENURE COM CHURN ACIMA DA MÉDIA GERAL
-- Comparação usando SUBQUERY.

SELECT
    tenure,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY tenure
HAVING taxa_churn > (
    SELECT
        100.0 * SUM(churn) / COUNT(churn)
    FROM Bank_Churn
)
ORDER BY tenure;


-- 13. TENURE COM CHURN ACIMA DA MÉDIA GERAL
-- Comparação usando CTE e CROSS JOIN.

WITH taxa_geral AS (
    SELECT
        ROUND(
            100.0 * SUM(churn) / COUNT(churn), 2
        ) AS taxa
    FROM Bank_Churn
)

SELECT
    tenure,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(
        100.0 * SUM(churn) / COUNT(churn), 2
    ) AS taxa_churn
FROM Bank_Churn
CROSS JOIN taxa_geral
GROUP BY tenure
HAVING taxa_churn > MAX(taxa_geral.taxa)
ORDER BY tenure;


-- 14. CHURN POR FAIXA ETÁRIA E STATUS DE ATIVIDADE

SELECT
    CASE
        WHEN age <= 30 THEN 'Até 30'
        WHEN age <= 40 THEN '31 a 40'
        WHEN age <= 50 THEN '41 a 50'
        ELSE 'Mais de 50'
    END AS faixa_etaria,
    is_active_member AS status_ativo,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY faixa_etaria, is_active_member
ORDER BY MIN(age), is_active_member;


-- 15. CHURN POR FAIXA DE CREDIT SCORE

SELECT
    CASE
        WHEN creditscore < 600 THEN 'Abaixo de 600'
        WHEN creditscore >= 600 AND creditscore < 700 THEN '600 a 699'
        WHEN creditscore >= 700 AND creditscore < 800 THEN '700 a 799'
        ELSE '800 ou mais'
    END AS faixa_score,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY faixa_score
ORDER BY MIN(creditscore) ASC;


-- 16. CHURN POR TEMPO DE RELACIONAMENTO E NÚMERO DE PRODUTOS

SELECT
    tenure,
    num_of_products,
    COUNT(customerid) AS total_clientes,
    SUM(churn) AS n_cancelamentos,
    ROUND(100.0 * SUM(churn) / COUNT(churn), 2) AS taxa_churn
FROM Bank_Churn
GROUP BY tenure, num_of_products
ORDER BY tenure, num_of_products;
