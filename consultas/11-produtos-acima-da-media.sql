-- Quais produtos venderam acima da média de quantidade dos demais produtos?

WITH QuantidadePorProduto AS (
SELECT ProdutoID, SUM(Quantidade) as SomaQuantidade FROM ItensPedido
GROUP BY ProdutoID
)

SELECT p.Nome, SomaQuantidade FROM QuantidadePorProduto as q
JOIN Produtos AS p ON q.ProdutoID = p.ProdutoID
WHERE q.SomaQuantidade > (SELECT AVG(SomaQuantidade) FROM QuantidadePorProduto)
ORDER BY q.SomaQuantidade DESC

