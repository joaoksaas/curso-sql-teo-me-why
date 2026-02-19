WITH tb_diario AS (
    SELECT substr(DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT IdTransacao) as qtdeTransacao

    FROM transacoes

    GROUP BY dtDia
    ORDER BY dtDia

),

tb_acum AS (
    SELECT *,
        sum(qtdeTransacao) OVER (ORDER BY dtDia) AS qtdeTransacaoAcum
    FROM tb_diario

)

SELECT *
FROM tb_acum
WHERE qtdeTransacaoAcum > 100000
ORDER BY qtdeTransacaoAcum
LIMIT 1;

WITH tb_dia_cliente as (
    SELECT substr(DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT idCliente) as qtdeCliente
    FROM clientes

    GROUP BY dtDia

),

tb_acum as (
    SELECT *,
        sum(qtdeCliente) OVER (ORDER BY dtDia) AS qtdeClienteAcum

    FROM tb_dia_cliente

)

SELECT * FROM tb_acum
ORDER BY dtDia


