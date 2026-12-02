
CREATE TABLE ingrediente (
                ingrediente_id NUMBER(10) NOT NULL,
                nome_ingrediente VARCHAR2(255) NOT NULL,
                unidade_medida VARCHAR2(2) NOT NULL,
                preco_unitario NUMBER(10,4) NOT NULL,
                descricao VARCHAR2(255) NOT NULL,
                ativo NUMBER NOT NULL,
                data_criacao DATE NOT NULL,
                data_atualizacao DATE NOT NULL,
                CONSTRAINT INGREDIENTE_ID PRIMARY KEY (ingrediente_id)
);


CREATE TABLE receita (
                receita_id NUMBER(10) NOT NULL,
                nome_receita VARCHAR2(255) NOT NULL,
                descricao VARCHAR2(255) NOT NULL,
                tempo_preparo_min NUMBER(5) NOT NULL,
                ativo NUMBER NOT NULL,
                data_criacao DATE NOT NULL,
                data_atualizacao DATE NOT NULL,
                CONSTRAINT RECEITA_ID PRIMARY KEY (receita_id)
);


CREATE TABLE ingrediente_receita (
                ingrediente_receita_id NUMBER(10) NOT NULL,
                quantidade NUMBER(6,3) NOT NULL,
                ingrediente_id NUMBER(10) NOT NULL,
                receita_id NUMBER(10) NOT NULL,
                data_criacao DATE NOT NULL,
                data_atualizacao DATE NOT NULL,
                CONSTRAINT INGREDIENTE_RECEITA_ID PRIMARY KEY (ingrediente_receita_id)
);


CREATE TABLE tipo_marmita (
                tipo_marmita_id NUMBER(10) NOT NULL,
                nome_tipo VARCHAR2(255) NOT NULL,
                peso_marmita NUMBER(6,3) NOT NULL,
                descricao VARCHAR2(255) NOT NULL,
                ativo NUMBER NOT NULL,
                data_criacao DATE NOT NULL,
                data_atualizacao DATE NOT NULL,
                CONSTRAINT TIPO_MARMITA_ID PRIMARY KEY (tipo_marmita_id)
);


CREATE TABLE marmita (
                marmita_id NUMBER(10) NOT NULL,
                nome_marmita VARCHAR2(255) NOT NULL,
                disponivel NUMBER NOT NULL,
                preco_venda NUMBER(6,2) NOT NULL,
                tipo_marmita_id NUMBER(10) NOT NULL,
                receita_id NUMBER(10) NOT NULL,
                data_criacao DATE NOT NULL,
                data_atualizacao DATE NOT NULL,
                CONSTRAINT MARMITA_ID PRIMARY KEY (marmita_id)
);


ALTER TABLE ingrediente_receita ADD CONSTRAINT INGREDIENTE_INGREDIENTE_REC145
FOREIGN KEY (ingrediente_id)
REFERENCES ingrediente (ingrediente_id)
NOT DEFERRABLE;

ALTER TABLE marmita ADD CONSTRAINT RECEITA_MARMITA_FK
FOREIGN KEY (receita_id)
REFERENCES receita (receita_id)
NOT DEFERRABLE;

ALTER TABLE ingrediente_receita ADD CONSTRAINT RECEITA_INGREDIENTE_RECEITA_FK
FOREIGN KEY (receita_id)
REFERENCES receita (receita_id)
NOT DEFERRABLE;

ALTER TABLE marmita ADD CONSTRAINT TIPO_MARMITA_MARMITA_FK
FOREIGN KEY (tipo_marmita_id)
REFERENCES tipo_marmita (tipo_marmita_id)
NOT DEFERRABLE;