-- Existem clientes cadastrados que nunca compraram? Quem são?


SELECT c.Nome FROM Clientes AS c
LEFT JOIN Pedidos as p ON c.ClienteID = p.ClienteID
WHERE p.PedidoID IS NULL

