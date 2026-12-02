SELECT
    m.marmita_id,
    m.nome_marmita,
    m.preco_venda,
    m.data_atualizacao AS atualizacao_marmita,
    r.receita_id,
    r.nome_receita,
    r.tempo_preparo_min,
    r.data_atualizacao AS atualizacao_receita
FROM marmita m
INNER JOIN receita r
    ON r.receita_id = m.receita_id
WHERE m.data_atualizacao >= DATE '2024-07-01'
  AND m.data_atualizacao < DATE '2024-12-01'
  AND r.data_atualizacao >= DATE '2024-07-01'
  AND r.data_atualizacao < DATE '2024-12-01'
ORDER BY m.data_atualizacao, m.marmita_id;
