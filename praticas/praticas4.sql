-- maneira menos correta da curva de Churn do curso de SQL

-- SELECT substr(DtCriacao, 1, 10) AS dtDia, count(DISTINCT IdCliente) AS qtdeCliente

-- FROM transacoes

-- WHERE DtCriacao >= '2025-08-25'
-- AND DtCriacao < '2025-08-30'

-- GROUP BY dtDia

WITH tb_clientes_d1 AS (
    SELECT DISTINCT IdCliente

    FROM transacoes

    WHERE DtCriacao >= '2025-08-25'
    AND DtCriacao < '2025-08-26'
),

tb_join AS (

    SELECT count(DISTINCT t1.IdCliente) AS qtdeCliente,
        substr(t2.DtCriacao, 1, 10) AS dtDia,
        1. * count(DISTINCT t1.IdCliente) / (SELECT count(*) from tb_clientes_d1) AS pctRetencao,
        1 - 1. * count(DISTINCT t1.IdCliente) / (SELECT count(*) from tb_clientes_d1) AS pctRetencao

    FROM tb_clientes_d1 AS t1

    LEFT JOIN transacoes AS t2
    ON t1.IdCliente = t2.IdCliente

    WHERE t2.DtCriacao >= '2025-08-25'
    AND t2.DtCriacao < '2025-08-30'

    GROUP BY dtDia;

)

SELECT * FROM tb_join