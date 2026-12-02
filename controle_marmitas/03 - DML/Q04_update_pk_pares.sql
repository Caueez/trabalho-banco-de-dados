
UPDATE marmita
SET preco_venda = preco_venda * 1.05
WHERE MOD(marmita_id, 2) = 0;

SELECT marmita_id, nome_marmita, preco_venda
FROM marmita
WHERE MOD(marmita_id, 2) = 0;