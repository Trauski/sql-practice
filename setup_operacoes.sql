CREATE DATABASE IF NOT EXISTS estudos;
USE estudos;

DROP TABLE IF EXISTS operacoes;

CREATE TABLE operacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moeda VARCHAR(10),
    tipo VARCHAR(6),            -- 'compra' ou 'venda'
    quantidade DECIMAL(18, 8),
    preco_usd DECIMAL(18, 2),
    data_operacao DATE
);

INSERT INTO operacoes (moeda, tipo, quantidade, preco_usd, data_operacao) VALUES
('BTC', 'compra', 0.05000000, 65000.00, '2026-11-02'),
('ETH', 'compra', 1.20000000, 3300.00, '2026-11-05'),
('SOL', 'compra', 10.00000000, 200.00, '2026-11-10'),
('BTC', 'venda', 0.02000000, 69000.00, '2026-11-18'),
('ADA', 'compra', 500.00000000, 0.60, '2026-11-20'),
('ETH', 'venda', 0.50000000, 3150.00, '2026-11-25'),
('BTC', 'compra', 0.00012345, 67500.00, '2026-12-01'),
('SOL', 'venda', 4.00000000, 230.00, '2026-12-03');