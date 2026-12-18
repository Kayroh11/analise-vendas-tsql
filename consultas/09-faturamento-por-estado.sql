-- Qual é o faturamento por estado do cliente?

SELECT	c.Estado,
		SUM(i.Quantidade * i.PrecoUnitario) AS Faturamento
FROM Pedidos AS p
JOIN ItensPedido AS i ON i.PedidoID = p.PedidoID
JOIN Clientes AS c ON c.ClienteID = p.ClienteID
GROUP BY c.Estado
ORDER BY Faturamento DESC;
		