SELECT *
FROM clientes
WHERE flEmail = 1;

SELECT *
FROM transacoes
WHERE QtdePontos = 50;

SELECT IdCliente, QtdePontos
FROM clientes
WHERE QtdePontos >= 500
ORDER BY QtdePontos DESC;

SELECT *
FROM produtos
/*
WHERE DescNomeProduto = 'Churn_10pp'
OR DescNomeProduto = 'Churn_2pp'
OR DescNomeProduto = 'Churn_5pp';
*/

-- WHERE DescNomeProduto IN ('Churn_10pp', 'Churn_2pp', 'Churn_5pp');

WHERE DescNomeProduto LIKE 'Churn%';

