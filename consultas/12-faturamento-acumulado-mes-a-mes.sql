-- Qual é o faturamento acumulado mês a mês?
WITH FaturamentoMensal AS (
SELECT	MONTH(p.DataPedido) AS Mês,
		YEAR(p.DataPedido) AS Ano,
		SUM(i.Quantidade * i.PrecoUnitario) AS Faturamento
FROM ItensPedido AS i
JOIN Pedidos AS p ON p.PedidoID = i.PedidoID
GROUP BY MONTH(p.DataPedido), YEAR(p.DataPedido)
)

SELECT Mês,
Ano,
Faturamento,
SUM(Faturamento) OVER (ORDER BY Ano, Mês) AS FaturamentoAcumulado
FROM FaturamentoMensal
ORDER BY Ano, Mês;
