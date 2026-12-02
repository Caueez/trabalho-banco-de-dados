
ALTER TABLE ingrediente
ADD CONSTRAINT CK_ING_PRECO CHECK (preco_unitario > 0);

ALTER TABLE ingrediente
ADD CONSTRAINT CK_ING_ATIVO CHECK (ativo IN (0, 1));

ALTER TABLE receita
ADD CONSTRAINT CK_REC_TEMPO CHECK (tempo_preparo_min > 0);

ALTER TABLE receita
ADD CONSTRAINT CK_REC_ATIVO CHECK (ativo IN (0, 1));

ALTER TABLE tipo_marmita
ADD CONSTRAINT CK_TIPO_PESO CHECK (peso_marmita > 0);

ALTER TABLE tipo_marmita
ADD CONSTRAINT CK_TIPO_ATIVO CHECK (ativo IN (0, 1));

ALTER TABLE marmita
ADD CONSTRAINT CK_MAR_PRECO CHECK (preco_venda > 0);

ALTER TABLE marmita
ADD CONSTRAINT CK_MAR_DISPONIVEL CHECK (disponivel IN (0, 1));

ALTER TABLE ingrediente_receita
ADD CONSTRAINT CK_IR_QUANTIDADE CHECK (quantidade > 0);

ALTER TABLE ingrediente_receita
ADD CONSTRAINT UK_IR_RECEITA_INGREDIENTE UNIQUE (receita_id, ingrediente_id);



CREATE INDEX IX_MARMITA_TIPO
ON marmita (tipo_marmita_id);

CREATE INDEX IX_MARMITA_RECEITA
ON marmita (receita_id);

CREATE INDEX IX_IR_INGREDIENTE
ON ingrediente_receita (ingrediente_id);

CREATE INDEX IX_MARMITA_DISPONIVEL
ON marmita (disponivel);

CREATE INDEX IX_INGREDIENTE_ATIVO
ON ingrediente (ativo);

CREATE INDEX IX_RECEITA_ATIVO
ON receita (ativo);