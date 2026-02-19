WITH tb_clientes_janeiro AS (
    SELECT DISTINCT IdCliente
    FROM transacoes
    WHERE dtCriacao >= '2025-01-01'
    AND dtCriacao < '2025-02-01'
),

tb_clientes_curso AS (

    SELECT t1.*,
    t2.IdTransacao,
    t2.DtCriacao
    FROM tb_clientes_janeiro AS t1
    LEFT JOIN transacoes AS t2
    ON t1.IdCliente = t2.IdCliente

    WHERE t2.DtCriacao >= '2025-08-25'
    AND t2.DtCriacao < '2025-08-30'
)

SELECT count(distinct t1.IdCliente) AS clienteJaneiro,
count(DISTINCT t2.idCliente) AS clienteCurso
FROM tb_clientes_janeiro AS t1
LEFT JOIN tb_clientes_curso AS t2
ON t1.IdCliente = t2.IdCliente
