SELECT *

FROM transacao_produto AS t1

WHERE t1.IdProduto IN (
    SELECT Idproduto
    FROM produtos
    WHERE DescNomeProduto = 'Resgatar Ponei'
)
-- é de dentro para fora, primeiro oq está entre parênteses

SELECT count(DISTINCT IdCliente)

FROM transacoes AS t1

WHERE t1.IdCliente IN (
    SELECT DISTINCT idCliente
    FROM transacoes
    WHERE substr(DtCriacao, 1, 10) = '2025-08-25'
)
AND substr(t1.DtCriacao, 1, 10) = '2025-08-29'

