
SELECT
    m.marmita_id,
    m.nome_marmita,
    t.tipo_marmita_id,
    t.nome_tipo,
    t.descricao AS descricao_tipo,
    r.receita_id,
    r.nome_receita,
    r.descricao AS descricao_receita
FROM marmita m
INNER JOIN tipo_marmita t
    ON t.tipo_marmita_id = m.tipo_marmita_id
INNER JOIN receita r
    ON r.receita_id = m.receita_id
WHERE LENGTH(m.nome_marmita) > 20
   OR LENGTH(t.nome_tipo) > 20
   OR LENGTH(t.descricao) > 20
   OR LENGTH(r.nome_receita) > 20
   OR LENGTH(r.descricao) > 20
ORDER BY m.marmita_id;