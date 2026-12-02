INSERT INTO tipo_marmita (
    tipo_marmita_id, nome_tipo, peso_marmita, descricao, ativo,
    data_criacao, data_atualizacao
) VALUES (
    1, 'TRADICIONAL', 450,
    'Refeicao completa com arroz integral e proteina grelhada.', 1,
    DATE '2024-08-15', DATE '2024-08-15'
);

INSERT INTO tipo_marmita (
    tipo_marmita_id, nome_tipo, peso_marmita, descricao, ativo,
    data_criacao, data_atualizacao
) VALUES (
    2, 'FITNESS ALTA PROTEINA', 400,
    'Marmita com maior proporcao de proteina e acompanhamentos leves.', 1,
    DATE '2024-11-15', DATE '2024-11-15'
);

INSERT INTO receita (
    receita_id, nome_receita, descricao, tempo_preparo_min, ativo,
    data_criacao, data_atualizacao
) VALUES (
    10, 'Frango grelhado com arroz integral',
    'Receita com peito de frango grelhado e porcao de arroz integral.',
    35, 1, DATE '2024-08-15', DATE '2024-08-15'
);

INSERT INTO receita (
    receita_id, nome_receita, descricao, tempo_preparo_min, ativo,
    data_criacao, data_atualizacao
) VALUES (
    11, 'Frango com arroz integral e ervas',
    'Variacao de frango grelhado com arroz integral e temperos naturais.',
    40, 1, DATE '2024-11-15', DATE '2024-11-15'
);

INSERT INTO ingrediente (
    ingrediente_id, nome_ingrediente, unidade_medida,
    preco_unitario, descricao, ativo, data_criacao, data_atualizacao
) VALUES (
    101, 'Arroz integral', 'G', 0.0080,
    'Grao integral cru utilizado como acompanhamento das marmitas.', 1,
    DATE '2024-08-15', DATE '2024-08-15'
);

INSERT INTO ingrediente (
    ingrediente_id, nome_ingrediente, unidade_medida,
    preco_unitario, descricao, ativo, data_criacao, data_atualizacao
) VALUES (
    102, 'Peito de frango', 'G', 0.0250,
    'Peito de frango sem pele e sem osso utilizado como proteina principal.', 1,
    DATE '2024-11-15', DATE '2024-11-15'
);

INSERT INTO marmita (
    marmita_id, nome_marmita, disponivel, preco_venda,
    tipo_marmita_id, receita_id, data_criacao, data_atualizacao
) VALUES (
    1001, 'Marmita tradicional de frango com arroz integral',
    1, 24.90, 1, 10, DATE '2024-08-15', DATE '2024-08-15'
);

INSERT INTO marmita (
    marmita_id, nome_marmita, disponivel, preco_venda,
    tipo_marmita_id, receita_id, data_criacao, data_atualizacao
) VALUES (
    1002, 'Marmita fitness de frango grelhado com arroz integral',
    1, 29.90, 2, 11, DATE '2024-11-15', DATE '2024-11-15'
);

INSERT INTO ingrediente_receita (
    ingrediente_receita_id, quantidade, ingrediente_id, receita_id,
    data_criacao, data_atualizacao
) VALUES (
    201, 150.000, 101, 10, DATE '2024-08-15', DATE '2024-08-15'
);

INSERT INTO ingrediente_receita (
    ingrediente_receita_id, quantidade, ingrediente_id, receita_id,
    data_criacao, data_atualizacao
) VALUES (
    202, 120.000, 102, 10, DATE '2024-08-15', DATE '2024-08-15'
);
