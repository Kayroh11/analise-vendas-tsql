-- Quais clientes fizeram mais de 5 pedidos?

SELECT	c.Nome,
		COUNT(DISTINCT p.PedidoID) AS QuantidadePedidos
FROM Pedidos AS p
JOIN Clientes AS c ON c.ClienteID = p.ClienteID
GROUP BY c.Nome
HAVING COUNT(DISTINCT p.PedidoID) > 5
ORDER BY QuantidadePedidos DESC;
