-- Quantos pedidos foram feitos e qual é o ticket médio por pedido?

SELECT COUNT(DISTINCT PedidoID) AS PedidosFeitos, SUM(PrecoUnitario*Quantidade) / COUNT(DISTINCT PedidoID) AS TicketMedio FROM ItensPedido;