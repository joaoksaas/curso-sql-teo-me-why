SELECT IdTransacao, QtdePontos
FROM transacoes
WHERE qtdePontos = 1;

SELECT IdTransacao, DtCriacao,
strftime('%w', datetime(substr(DtCriacao, 1, 19))) AS dayofweek
FROM transacoes
WHERE dayofweek = '0' OR dayofweek = '6';

SELECT idCliente, QtdePontos
FROM clientes
WHERE QtdePontos = 0;

SELECT idCliente, QtdePontos
FROM clientes
WHERE QtdePontos <= 200 AND QtdePontos >= 100
ORDER BY QtdePontos ASC;

SELECT IdProduto, DescNomeProduto
FROM produtos
WHERE DescNomeProduto LIKE 'Venda de%';

SELECT IdProduto, DescNomeProduto
FROM produtos
WHERE DescNomeProduto LIKE '%Lover';

SELECT IdProduto, DescNomeProduto, DescCategoriaProduto
FROM produtos
WHERE DescCategoriaProduto = 'chapeu';

SELECT idTransacaoProduto, IdTransacao, IdProduto
FROM transacao_produto
WHERE IdProduto = 15;
