SELECT
    nome_ingrediente,
    UPPER(nome_ingrediente) AS nome_maiusculo,
    LOWER(nome_ingrediente) AS nome_minusculo,
    INITCAP(nome_ingrediente) AS nome_formatado,
    LENGTH(nome_ingrediente) AS tamanho_nome,
    SUBSTR(nome_ingrediente, 1, 10) AS primeiros_10_caracteres
FROM ingrediente;

SELECT
    nome_ingrediente,
    preco_unitario,
    ROUND(preco_unitario, 3) AS preco_arredondado,
    TRUNC(preco_unitario, 3) AS preco_truncado,
    CEIL(preco_unitario) AS teto_preco,
    FLOOR(preco_unitario) AS piso_preco,
    ABS(preco_unitario - 1) AS distancia_de_um
FROM ingrediente;

SELECT
    ingrediente_id,
    data_atualizacao,
    ADD_MONTHS(data_atualizacao, 1) AS data_mais_um_mes,
    MONTHS_BETWEEN(SYSDATE, data_atualizacao) AS meses_desde_atualizacao,
    LAST_DAY(data_atualizacao) AS ultimo_dia_do_mes,
    TRUNC(data_atualizacao, 'MM') AS primeiro_dia_do_mes,
    ROUND(data_atualizacao, 'MM') AS data_arredondada_para_mes
FROM ingrediente;

SELECT
    ingrediente_id,
    TO_DATE('15/08/2024', 'DD/MM/YYYY') AS data_convertida,
    TO_CHAR(data_atualizacao, 'DD/MM/YYYY') AS data_em_texto,
    TO_NUMBER('12345') AS texto_para_numero,
    CAST(preco_unitario AS VARCHAR2(30)) AS preco_em_texto,
    TO_TIMESTAMP('2024-08-15 12:30:00', 'YYYY-MM-DD HH24:MI:SS') AS data_hora_convertida
FROM ingrediente;

SELECT
    unidade_medida,
    SUM(preco_unitario) AS soma_precos_unitarios,
    COUNT(*) AS quantidade_ingredientes,
    AVG(preco_unitario) AS media_precos_unitarios,
    MIN(preco_unitario) AS menor_preco_unitario,
    MAX(preco_unitario) AS maior_preco_unitario
FROM ingrediente
GROUP BY unidade_medida;
