-- Qual é o faturamento por categoria de produto?

SELECT c.Nome, SUM(i.Quantidade*i.PrecoUnitario) as Faturamento FROM ItensPedido as i
JOIN Produtos AS p ON p.ProdutoID = i.ProdutoID
JOIN Categorias AS c ON c.CategoriaID = p.CategoriaID 
GROUP BY c.Nome
ORDER BY Faturamento DESC