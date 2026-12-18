-- Qual vendedor mais faturou e quantos pedidos ele fez?

SELECT TOP 1	v.Nome,
				COUNT (DISTINCT i.PedidoID) as QuantidadePedidos,
				SUM(i.Quantidade * i.PrecoUnitario) as Faturamento
FROM Pedidos AS p
JOIN Vendedores AS v ON p.VendedorID = v.VendedorID
JOIN ItensPedido AS i ON p.PedidoID = i.PedidoID
GROUP BY v.Nome
ORDER BY Faturamento DESC;


