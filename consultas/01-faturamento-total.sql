-- Qual é o faturamento total da loja?

SELECT SUM(PrecoUnitario*Quantidade) AS FaturamentoTotal FROM ItensPedido;