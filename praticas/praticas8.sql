WITH tb_cliente_semana AS (
    SELECT idCliente,
        strftime('%w', substr(DtCriacao, 1, 10)) AS dtDiaSemana,
        count(DISTINCT IdTransacao) as qtdeTransacao

    FROM transacoes

    GROUP BY idCliente, dtDiaSemana

),

tb_rn as(
    SELECT *,
        row_number() OVER (PARTITION BY idCliente ORDER BY qtdeTransacao DESC) AS rn
    FROM tb_cliente_semana

)

SELECT *
FROM tb_rn
WHERE rn = 1
