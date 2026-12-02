SELECT
    nome_tipo,
    RPAD(
        LPAD(
            SUBSTR(nome_tipo, 1, 60),
            LENGTH(SUBSTR(nome_tipo, 1, 60))
                + FLOOR((60 - LENGTH(SUBSTR(nome_tipo, 1, 60))) / 2),
            '*'
        ),
        60,
        '*'
    ) AS nome_centralizado_60,
    LENGTH(
        RPAD(
            LPAD(
                SUBSTR(nome_tipo, 1, 60),
                LENGTH(SUBSTR(nome_tipo, 1, 60))
                    + FLOOR((60 - LENGTH(SUBSTR(nome_tipo, 1, 60))) / 2),
                '*'
            ),
            60,
            '*'
        )
    ) AS total_caracteres
FROM tipo_marmita;