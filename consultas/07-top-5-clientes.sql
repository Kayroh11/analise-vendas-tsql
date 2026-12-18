-- Quem são os 5 clientes que mais compraram, em valor?

SELECT TOP 5	c.Nome, 
				SUM(i.Quantidade * i.PrecoUnitario) as ValorComprado
FROM Pedidos AS p
JOIN Clientes AS c ON c.ClienteID = p.ClienteID
JOIN ItensPedido as i ON i.PedidoID = p.PedidoID
GROUP BY c.Nome
ORDER BY ValorComprado DESC