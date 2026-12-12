USE estudos;

SELECT moeda, tipo, preco_usd -- ex. sql01 do dia 03
FROM operacoes
ORDER BY preco_usd DESC;

SELECT DISTINCT moeda -- ex. sql02 do dia 03
FROM operacoes
ORDER BY moeda ASC;

SELECT * FROM operacoes -- ex. sql03 do dia 03
ORDER BY data_operacao DESC, id DESC -- Desempate de data igual por ID mais recente
LIMIT 3;

SELECT moeda, tipo, quantidade, preco_usd, -- ex. sql04 do dia 03
ROUND(quantidade * preco_usd, 2) AS valor_total
FROM operacoes
ORDER BY moeda ASC, valor_total DESC; 
-- ASC de moeda poderia ser oculto porque é o padrão, mas assim deixa explícito.
-- IMPORTANTE: valor_total funciona no ORDER BY devido à ordem lógica de execução
-- Ordem lógica: FROM → WHERE → SELECT → ORDER BY → LIMIT.
-- No dia 02, vimos que para WHERE o apelido valor_total não funcionava,
-- pois ainda não tinha sido criado (SELECT vem depois de WHERE).

SELECT moeda, tipo, quantidade, preco_usd, -- ex. sql05 do dia 03
ROUND(quantidade * preco_usd, 2) as valor_total
FROM operacoes
WHERE moeda != 'BTC' AND tipo = 'compra' -- <> ou != (diferente de)
ORDER BY valor_total DESC
LIMIT 1;

SELECT DISTINCT moeda, tipo
FROM operacoes
ORDER BY moeda;


