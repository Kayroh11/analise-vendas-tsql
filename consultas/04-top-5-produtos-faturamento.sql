-- Quais são os 5 produtos que mais faturaram?

SELECT TOP 5 p.Nome, SUM(i.Quantidade*i.PrecoUnitario) as FaturamentoProduto FROM ItensPedido as i
JOIN Produtos AS p ON p.ProdutoID = i.ProdutoID
GROUP BY p.ProdutoID, p.Nome
ORDER BY FaturamentoProduto DESC 