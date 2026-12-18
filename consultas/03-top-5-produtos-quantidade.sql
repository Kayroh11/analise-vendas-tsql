-- Quais são os 5 produtos mais vendidos em quantidade?

SELECT TOP 5 p.Nome, SUM(i.Quantidade) as QuantidadeVendida FROM ItensPedido as i
JOIN Produtos AS p ON p.ProdutoID = i.ProdutoID
GROUP BY p.ProdutoID, p.Nome
ORDER BY QuantidadeVendida DESC 