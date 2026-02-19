SELECT avg(QtdePontos) AS mediaCarteira,
    min(QtdePontos) AS minCarteira,
    max(QtdePontos) AS maxCarteira,
    sum(flTwitch)

FROM clientes