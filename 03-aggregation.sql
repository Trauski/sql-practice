USE estudos;
SELECT * FROM operacoes;

SELECT COUNT(*) AS qtd, MAX(quantidade) AS maior_quantidade -- Funções de agregação
FROM operacoes
WHERE moeda = 'ETH';

SELECT COUNT(*) AS contagem_operacoes
FROM operacoes;

SELECT COUNT(*) AS cont_compras
FROM operacoes
WHERE tipo = 'compra';

SELECT COUNT(*) AS qtd, 
MAX(preco_usd) AS maior_preco, 
MIN(preco_usd) AS menor_preco, 
ROUND(AVG(preco_usd), 2) AS preco_medio
FROM operacoes
WHERE moeda = 'BTC';

SELECT COUNT(moeda) AS moedas_distintas
FROM operacoes;

SELECT tipo, quantidade, preco_usd,
ROUND(quantidade * preco_usd, 2) AS valor
FROM operacoes;

SELECT ROUND(SUM(quantidade * preco_usd), 2) AS soma_compras
FROM operacoes
WHERE tipo = 'compra';

SELECT ROUND(SUM(quantidade * preco_usd), 2) AS soma_vendas
FROM operacoes
WHERE tipo = 'venda';

SELECT ROUND(AVG(preco_usd), 2) AS media_btc,
SUM(quantidade * preco_usd) AS total_gasto,
SUM(quantidade) AS soma_qtd,
ROUND(SUM(quantidade * preco_usd)/SUM(quantidade), 2) AS media_ponderada -- Comprou mais qtd próximo ao valor 65k.
FROM operacoes															 -- Média ponderada faz mais sentido aqui.
WHERE moeda = 'BTC' AND tipo = 'compra';