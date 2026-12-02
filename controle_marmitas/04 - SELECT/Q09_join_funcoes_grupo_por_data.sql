SELECT
    ir.data_atualizacao,
    COUNT(*) AS quantidade_de_componentes,
    COUNT(DISTINCT r.receita_id) AS quantidade_de_receitas,
    COUNT(DISTINCT i.ingrediente_id) AS quantidade_de_ingredientes,
    SUM(ir.quantidade) AS quantidade_total_ingredientes,
    AVG(ir.quantidade) AS quantidade_media,
    MIN(ir.quantidade) AS menor_quantidade,
    MAX(ir.quantidade) AS maior_quantidade
FROM receita r
INNER JOIN ingrediente_receita ir
    ON ir.receita_id = r.receita_id
INNER JOIN ingrediente i
    ON i.ingrediente_id = ir.ingrediente_id
GROUP BY ir.data_atualizacao
HAVING COUNT(*) > 1
ORDER BY ir.data_atualizacao;
