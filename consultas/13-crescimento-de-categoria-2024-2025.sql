-- Qual categoria teve o maior crescimento de faturamento de 2024 para 2025?

WITH FaturamentoCategoriaAno AS (
SELECT	c.Nome,
		YEAR(p.DataPedido) AS Ano,
		SUM(i.Quantidade * i.PrecoUnitario) AS Faturamento
FROM ItensPedido AS i
JOIN Produtos AS pr ON pr.ProdutoID = i.ProdutoID
JOIN Pedidos AS p ON i.PedidoID = p.PedidoID
JOIN Categorias AS c ON c.CategoriaID = pr.CategoriaID
GROUP BY c.Nome, YEAR(p.DataPedido)
)

SELECT	Atual.Nome AS Categoria,
		Anterior.Faturamento AS Faturamento2024,
		Atual.Faturamento AS Faturamento2025,
		Atual.Faturamento - Anterior.Faturamento AS CrescimentosReais,
		CAST((Atual.Faturamento - Anterior.Faturamento)/Anterior.Faturamento*100 AS DECIMAL(10,2)) as CrescimentoPercentual
FROM FaturamentoCategoriaAno AS Atual
JOIN FaturamentoCategoriaAno AS Anterior ON Anterior.Nome = Atual.Nome
WHERE Atual.Ano = 2025 AND Anterior.Ano = 2024
ORDER BY CrescimentoPercentual DESC