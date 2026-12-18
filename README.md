# Análise de Vendas com T-SQL

Projeto de estudo em que analisei as vendas de uma loja fictícia usando apenas consultas SQL no SQL Server. A ideia foi responder perguntas reais de negócio, em três níveis de dificuldade, e registrar o que cada resultado mostra.

## Sobre os dados

O banco foi criado para o estudo, com dados fictícios de 2024 e 2025:

- 5 categorias e 20 produtos
- 28 clientes e 5 vendedores
- 124 pedidos e 309 itens de pedido

O script `criar-banco-analise-vendas.sql` cria o banco `AnaliseVendas` e todas as tabelas. As 14 consultas ficam na pasta `consultas`, um arquivo por pergunta, cada um com a pergunta de negócio como comentário no topo.

## Perguntas respondidas

### Nível 1: agregações básicas

1. Qual é o faturamento total da loja?
2. Quantos pedidos foram feitos e qual é o ticket médio por pedido?
3. Quais são os 5 produtos mais vendidos em quantidade?
4. Quais são os 5 produtos que mais faturaram?

### Nível 2: JOINs e agrupamentos

5. Qual é o faturamento por categoria de produto?
6. Qual é o faturamento por mês, mostrando a sazonalidade?
7. Quem são os 5 clientes que mais compraram, em valor?
8. Qual vendedor mais faturou e quantos pedidos ele fez?
9. Qual é o faturamento por estado do cliente?

### Nível 3: HAVING, subqueries e CTEs

10. Quais clientes fizeram mais de 5 pedidos?
11. Quais produtos venderam acima da média de quantidade dos demais produtos?
12. Qual é o faturamento acumulado mês a mês?
13. Qual categoria teve o maior crescimento de faturamento de 2024 para 2025?
14. Existem clientes cadastrados que nunca compraram? Quem são?

## Principais insights

- **Volume não é faturamento.** O produto mais vendido em quantidade foi o Monitor 27 polegadas, com 38 unidades. Já em faturamento, quem liderou foi o Console GameBox X, com R$ 104.970. Olhar só a quantidade daria uma impressão errada de qual produto sustenta a loja.
- **Informática e Games concentram a receita.** Informática faturou R$ 154.787,60 e Games, R$ 129.163,80. Casa e Cozinha ficou por último, com R$ 44.289,60.
- **O fim do ano concentra as vendas.** Novembro de 2025 foi o pico da série, com R$ 67.040,90, e novembro de 2024 também se destacou. É o padrão clássico do varejo, com Black Friday e Natal puxando o resultado.
- **Poucos clientes concentram boa parte da receita.** Os 5 clientes que mais compraram somam cerca de R$ 228 mil, de um faturamento total de cerca de R$ 524 mil. A maior compradora foi Amanda Teixeira, com R$ 55.609.
- **O melhor vendedor também tem ticket acima da média.** André Costa faturou R$ 149.691,90 em 30 pedidos, cerca de R$ 4.990 por pedido, acima do ticket médio geral da loja, de R$ 4.230,78.
- **A receita é concentrada no Sudeste.** São Paulo liderou com R$ 117.326,10, seguido do Rio de Janeiro, com R$ 101.358,10. Minas Gerais ficou bem atrás, com R$ 20.300,40.
- **Existe um grupo de clientes recorrentes.** Nove clientes fizeram mais de 5 pedidos no período, com Elisa Rocha, Isabela Freitas e Vinicius Cardoso empatados no topo, com 9 pedidos cada.
- **Poucos produtos puxam o volume.** Nove produtos venderam acima da média de quantidade por produto, que ficou em torno de 21 unidades. O Monitor 27 polegadas liderou com 38 unidades.
- **O faturamento acumulado mostra o peso do fim de ano.** A loja fechou 2024 com R$ 270.523,60 acumulados e seguiu crescendo em 2025, com os saltos maiores nos últimos meses de cada ano.
- **Games foi a única categoria que cresceu.** De 2024 para 2025, Games saltou de R$ 48.686,50 para R$ 80.477,30, alta de 65,30%. Todas as outras caíram, e Informática, a líder em faturamento total, caiu 31,06%. É o tipo de leitura que orienta onde investir no ano seguinte.
- **Parte da base nunca comprou.** Três dos 28 clientes cadastrados nunca fizeram um pedido, cerca de 11% da base. São candidatos naturais a uma campanha de reativação.

## Técnicas utilizadas

- Funções de agregação: SUM, COUNT, COUNT DISTINCT e AVG
- JOINs entre tabelas de pedidos, itens, produtos, categorias, clientes e vendedores
- LEFT JOIN com IS NULL para encontrar clientes sem nenhum pedido
- GROUP BY e ORDER BY para agrupar e ordenar os resultados
- HAVING para filtrar grupos depois do agrupamento
- Funções de data YEAR() e MONTH() para a análise mensal
- CTEs e subqueries para comparar cada produto com a média de todos os produtos
- Função de janela SUM com OVER para o faturamento acumulado mês a mês
- Self join para colocar 2024 e 2025 lado a lado e calcular o crescimento por categoria
- CAST para formatar o percentual de crescimento com duas casas decimais

## Como executar

1. Execute `criar-banco-analise-vendas.sql` no SQL Server para criar o banco e as tabelas.
2. Abra os arquivos da pasta `consultas` na ordem, da pergunta 1 até a 14.
3. Cada consulta traz a pergunta de negócio como comentário no topo.

## O que aprendi

Este projeto foi uma revisão de SQL depois de um tempo sem praticar, subindo a dificuldade pergunta a pergunta. Os pontos que mais fixaram:

- Depois de um JOIN que multiplica linhas, contar entidades exige COUNT DISTINCT, senão o número sai inflado sem dar erro.
- WHERE filtra linhas antes do agrupamento, HAVING filtra grupos depois. Comparar cada item com a média de todos pede subquery: calcula a média separada e depois compara um por um.
- Apelido criado no SELECT só pode ser usado no ORDER BY, porque o GROUP BY e as outras colunas do SELECT são processados antes de o apelido existir.
- Na função de janela, a ordem dentro do OVER é a ordem em que a soma anda, e precisa ser a linha do tempo, mesmo que a exibição das colunas siga outro gosto.
- Self join é ler a mesma tabela duas vezes com apelidos diferentes, uma cópia para cada ano, e ligar as duas pela categoria.
