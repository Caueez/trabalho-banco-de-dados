INSERT INTO ingrediente_receita (
    ingrediente_receita_id, quantidade, ingrediente_id, receita_id,
    data_criacao, data_atualizacao
) VALUES (
    203, 120.000, 101, 11, TRUNC(SYSDATE) - 30, TRUNC(SYSDATE) - 30
);

INSERT INTO ingrediente_receita (
    ingrediente_receita_id, quantidade, ingrediente_id, receita_id,
    data_criacao, data_atualizacao
) VALUES (
    204, 150.000, 102, 11, TRUNC(SYSDATE) - 30, TRUNC(SYSDATE) - 30
);
