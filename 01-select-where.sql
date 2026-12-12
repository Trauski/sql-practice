USE estudos;

SELECT * FROM operacoes;
SELECT COUNT(*) FROM operacoes;

SELECT moeda, quantidade, preco_usd 
FROM operacoes 
WHERE tipo = 'compra';

SELECT moeda, data_operacao
FROM operacoes
-- WHERE (moeda = 'BTC' OR moeda = 'ETH')
-- outra opção é usar IN ao inve´s de 2x OR
WHERE moeda IN ('BTC', 'ETH') 
AND data_operacao >= '2026-11-01' 
AND data_operacao < '2026-12-01';
-- outra opção para esse caso (DATE) seria:
-- AND data_operacao BETWEEN '2026-11-01' AND '2026-11-30'; 
-- Tomar cuidado com casos de data e hora (DATETIME ou TIMESTAMP),
-- mais seguro o padrão usado acima.

SELECT moeda, tipo, quantidade, preco_usd,
ROUND(quantidade * preco_usd, 2) AS valor_total
FROM operacoes;

SELECT moeda, tipo, quantidade, preco_usd,
ROUND(quantidade * preco_usd, 2) AS valor_total
FROM operacoes
WHERE (quantidade * preco_usd) > 2000 AND moeda <> 'ETH'; 
-- WHERE valor_total não funciona pois o SELECT AS
-- gera as colunas resultantes após o filtro WHERE