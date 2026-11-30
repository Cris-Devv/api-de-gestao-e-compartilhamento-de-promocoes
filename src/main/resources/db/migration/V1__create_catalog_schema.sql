
-- =========================================================
-- V1 - Estrutura inicial do banco de dados do catalogo
-- Banco: SQL Server
-- =========================================================

-- ---------------------------------------------------------
-- 1. PRODUTO
-- Tabela principal dos produtos fisicos e digitais.
-- ---------------------------------------------------------

CREATE TABLE produto (
                         sku VARCHAR(50) NOT NULL,
                         tipo_produto VARCHAR(31) NOT NULL,
                         nome VARCHAR(255) NOT NULL,
                         preco DECIMAL(12, 2) NOT NULL,
                         ativo BIT NOT NULL,

                         CONSTRAINT PK_produto PRIMARY KEY (sku)
);

-- ---------------------------------------------------------
-- 2. PRODUTO FISICO
-- Complementa os dados de um produto fisico.
-- O SKU tambem e chave estrangeira para produto.
-- ---------------------------------------------------------

CREATE TABLE produto_fisico (
                                sku VARCHAR(50) NOT NULL,
                                peso FLOAT NOT NULL,
                                altura FLOAT NOT NULL,
                                largura FLOAT NOT NULL,
                                profundidade FLOAT NOT NULL,

                                CONSTRAINT PK_produto_fisico PRIMARY KEY (sku),
                                CONSTRAINT FK_produto_fisico_produto
                                    FOREIGN KEY (sku) REFERENCES produto(sku)
);

-- ---------------------------------------------------------
-- 3. PRODUTO DIGITAL
-- Complementa os dados de um produto digital.
-- ---------------------------------------------------------

CREATE TABLE produto_digital (
                                 sku VARCHAR(50) NOT NULL,
                                 link_download VARCHAR(255) NOT NULL,
                                 tipo_licenca VARCHAR(255) NOT NULL,

                                 CONSTRAINT PK_produto_digital PRIMARY KEY (sku),
                                 CONSTRAINT FK_produto_digital_produto
                                     FOREIGN KEY (sku) REFERENCES produto(sku)
);

-- ---------------------------------------------------------
-- 4. ESTOQUE
-- Cada registro de estoque pertence a um produto.
-- O SKU e chave primaria e estrangeira ao mesmo tempo.
-- ---------------------------------------------------------

CREATE TABLE estoque (
                         sku VARCHAR(50) NOT NULL,
                         quantidade_disponivel INT NOT NULL,

                         CONSTRAINT PK_estoque PRIMARY KEY (sku),
                         CONSTRAINT FK_estoque_produto
                             FOREIGN KEY (sku) REFERENCES produto(sku)
);

-- ---------------------------------------------------------
-- 5. PROMOCAO
-- Tabela principal das modalidades de promocao.
-- O SKU pode ser nulo para cupons globais.
-- ---------------------------------------------------------

CREATE TABLE promocao (
                          id BIGINT IDENTITY(1,1) NOT NULL,
                          ativa BIT NOT NULL,
                          sku_produto VARCHAR(50) NULL,

                          CONSTRAINT PK_promocao PRIMARY KEY (id),
                          CONSTRAINT FK_promocao_produto
                              FOREIGN KEY (sku_produto) REFERENCES produto(sku)
);

-- ---------------------------------------------------------
-- 6. DESCONTO PERCENTUAL
-- Dados especificos de uma promocao percentual.
-- ---------------------------------------------------------

CREATE TABLE desconto_percentual (
                                     id BIGINT NOT NULL,
                                     percentual DECIMAL(5, 2) NOT NULL,

                                     CONSTRAINT PK_desconto_percentual PRIMARY KEY (id),
                                     CONSTRAINT FK_desconto_percentual_promocao
                                         FOREIGN KEY (id) REFERENCES promocao(id)
);

-- ---------------------------------------------------------
-- 7. DESCONTO POR QUANTIDADE
-- Dados especificos da promocao por quantidade.
-- ---------------------------------------------------------

CREATE TABLE desconto_quantidade (
                                     id BIGINT NOT NULL,
                                     qtd_minima INT NOT NULL,
                                     qtd_gratis INT NOT NULL,

                                     CONSTRAINT PK_desconto_quantidade PRIMARY KEY (id),
                                     CONSTRAINT FK_desconto_quantidade_promocao
                                         FOREIGN KEY (id) REFERENCES promocao(id)
);

-- ---------------------------------------------------------
-- 8. CUPOM PROMOCIONAL
-- Dados especificos dos cupons promocionais.
-- ---------------------------------------------------------

CREATE TABLE cupom_promocional (
                                   id BIGINT NOT NULL,
                                   codigo VARCHAR(255) NOT NULL,
                                   valor_fixo DECIMAL(12, 2) NOT NULL,
                                   validade DATE NOT NULL,

                                   CONSTRAINT PK_cupom_promocional PRIMARY KEY (id),
                                   CONSTRAINT UQ_cupom_promocional_codigo UNIQUE (codigo),
                                   CONSTRAINT FK_cupom_promocional_promocao
                                       FOREIGN KEY (id) REFERENCES promocao(id)
);

-- ---------------------------------------------------------
-- 9. CATALOGO
-- Armazena os catalogos criados pela aplicacao.
-- ---------------------------------------------------------

CREATE TABLE catalogo (
                          id_catalogo BIGINT IDENTITY(1,1) NOT NULL,
                          nome VARCHAR(255) NOT NULL,
                          descricao VARCHAR(255) NULL,
                          ativo BIT NOT NULL,

                          CONSTRAINT PK_catalogo PRIMARY KEY (id_catalogo)
);

-- ---------------------------------------------------------
-- 10. CATALOGO_PRODUTO
-- Relaciona produtos aos catalogos.
-- Um produto pode estar em varios catalogos.
-- Um catalogo pode conter varios produtos.
-- ---------------------------------------------------------

CREATE TABLE catalogo_produto (
                                  id_catalogo BIGINT NOT NULL,
                                  sku VARCHAR(50) NOT NULL,
                                  ordem INT NOT NULL,

                                  CONSTRAINT PK_catalogo_produto
                                      PRIMARY KEY (id_catalogo, sku),

                                  CONSTRAINT FK_catalogo_produto_catalogo
                                      FOREIGN KEY (id_catalogo) REFERENCES catalogo(id_catalogo),

                                  CONSTRAINT FK_catalogo_produto_produto
                                      FOREIGN KEY (sku) REFERENCES produto(sku)
);
