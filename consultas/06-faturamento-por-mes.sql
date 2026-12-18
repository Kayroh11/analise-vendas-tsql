-- Qual é o faturamento por mês, mostrando a sazonalidade?

SELECT  YEAR(p.DataPedido) as Ano,
        MONTH(p.DataPedido) as Mês,
        SUM(i.Quantidade * i.PrecoUnitario) as Faturamento
FROM ItensPedido as i
JOIN Pedidos as p ON p.PedidoID = i.PedidoID
GROUP BY YEAR(p.DataPedido), MONTH(p.DataPedido)
ORDER BY Ano, Mês;
