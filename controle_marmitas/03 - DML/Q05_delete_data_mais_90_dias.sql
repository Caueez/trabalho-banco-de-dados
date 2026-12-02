SELECT ingrediente_receita_id, receita_id, ingrediente_id, data_atualizacao
FROM ingrediente_receita
WHERE data_atualizacao < SYSDATE - 90;

DELETE FROM ingrediente_receita
WHERE data_atualizacao < SYSDATE - 90;

SELECT COUNT(*) AS total_restante
FROM ingrediente_receita;
