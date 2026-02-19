SELECT IdTransacao, QtdePontos,
CASE 
    WHEN QtdePontos < 10 THEN 'Baixo'
    WHEN QtdePontos < 500 THEN 'Médio'
    WHEN QtdePontos >= 500 THEN 'Alto'
END AS 'Classe'
FROM transacoes
ORDER BY QtdePontos DESC;


SELECT sum(flEmail) FROM clientes;

SELECT count(*) FROM clientes
WHERE flEmail = 1;

SELECT idCliente, sum(QtdePontos) AS totalPontos
FROM transacoes
WHERE DtCriacao >= '2025-05-01' AND DtCriacao < '2025-06-01'
AND QtdePontos > 0
GROUP BY IdCliente
ORDER BY sum(QtdePontos) DESC
LIMIT 1;

SELECT idClientE, count(*), count(DISTINCT IdTransacao)

FROM transacoes

WHERE DtCriacao >= '2024-01-01'
AND DtCriacao < '2025-01-01'

GROUP BY idCliente;

SELECT sum(QtdePontos),
count(DISTINCT substr(DtCriacao, 1, 10)) AS qtdeDiasUnicos,
sum(QtdePontos)/count(DISTINCT substr(DtCriacao, 1, 10)) AS avgPontosDia

FROM transacoes

WHERE QtdePontos > 0;

SELECT count(DISTINCT IdTransacao) AS qtdeTransacao, 
strftime('%w', substr(DtCriacao, 1, 10)) AS diaSemana
FROM transacoes
WHERE substr(DtCriacao, 1, 4) = '2025'
GROUP BY strftime('%w', substr(DtCriacao, 1, 10));
