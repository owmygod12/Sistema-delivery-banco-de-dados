
DROP DATABASE delivery_db;


CREATE DATABASE delivery_db
  CHARACTER SET  utf8mb4;
 

USE delivery_db;


-- 1. REGIÕES  (RNF04 – base para índice geográfico e filtro regional)

CREATE TABLE regioes (
  id           INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  nome         VARCHAR(100)     NOT NULL,
  estado       CHAR(2)          NOT NULL,
  cidade       VARCHAR(100)     NOT NULL,
  codigo_ibge  VARCHAR(10)               DEFAULT NULL,
  criado_em    TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_regioes PRIMARY KEY (id)
) ENGINE=InnoDB COMMENT='Zonas de entrega agrupadas por região geográfica';

CREATE INDEX idx_regioes_estado ON regioes (estado);


-- 2. ENDEREÇOS  (entidade compartilhada por usuários, entregadores e restaurantes)

CREATE TABLE enderecos (
  id           INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  logradouro   VARCHAR(200)     NOT NULL,
  numero       VARCHAR(20)      NOT NULL,
  complemento  VARCHAR(100)              DEFAULT NULL,
  bairro       VARCHAR(100)     NOT NULL,
  cidade       VARCHAR(100)     NOT NULL,
  estado       CHAR(2)          NOT NULL,
  cep          CHAR(8)          NOT NULL,   -- somente dígitos
  regiao_id    INT UNSIGNED              DEFAULT NULL,
  latitude     DECIMAL(10,7)             DEFAULT NULL,
  longitude    DECIMAL(10,7)             DEFAULT NULL,
  criado_em    TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_enderecos    PRIMARY KEY (id),
  CONSTRAINT fk_end_regiao   FOREIGN KEY (regiao_id) REFERENCES regioes (id)
             ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Endereços usados por usuários, entregadores e restaurantes';

CREATE INDEX idx_end_regiao  ON enderecos (regiao_id);
CREATE INDEX idx_end_cep     ON enderecos (cep);
CREATE INDEX idx_end_cidade  ON enderecos (cidade, estado);  -- RNF04


-- 3. USUÁRIOS / CLIENTES  (RF01)

CREATE TABLE usuarios (
  id              INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nome            VARCHAR(150)  NOT NULL,
  email           VARCHAR(200)  NOT NULL,
  senha_hash      VARCHAR(255)  NOT NULL,   -- RNF02: armazenamento seguro
  cpf             CHAR(11)      NOT NULL,   -- somente dígitos
  telefone        VARCHAR(20)            DEFAULT NULL,
  data_nascimento DATE                   DEFAULT NULL,
  endereco_id     INT UNSIGNED           DEFAULT NULL,
  data_cadastro   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ativo           TINYINT(1)    NOT NULL DEFAULT 1,
  CONSTRAINT pk_usuarios       PRIMARY KEY (id),
  CONSTRAINT uq_usuarios_email UNIQUE (email),
  CONSTRAINT uq_usuarios_cpf   UNIQUE (cpf),
  CONSTRAINT fk_usr_endereco   FOREIGN KEY (endereco_id) REFERENCES enderecos (id)
             ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Clientes cadastrados na plataforma (RF01)';

CREATE INDEX idx_usr_email  ON usuarios (email);
CREATE INDEX idx_usr_cpf    ON usuarios (cpf);
CREATE INDEX idx_usr_ativo  ON usuarios (ativo);

-- 4. ENTREGADORES  (RF02)

CREATE TABLE entregadores (
  id                INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  nome              VARCHAR(150)    NOT NULL,
  email             VARCHAR(200)    NOT NULL,
  senha_hash        VARCHAR(255)    NOT NULL,
  cpf               CHAR(11)        NOT NULL,
  cnh               VARCHAR(20)     NOT NULL,
  telefone          VARCHAR(20)     NOT NULL,
  tipo_veiculo      ENUM('bicicleta','moto','carro','van')
                                    NOT NULL DEFAULT 'moto',
  placa_veiculo     VARCHAR(10)              DEFAULT NULL,
  endereco_id       INT UNSIGNED             DEFAULT NULL,
  data_cadastro     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  disponivel        TINYINT(1)      NOT NULL DEFAULT 1,
  avaliacao_media   DECIMAL(3,2)    NOT NULL DEFAULT 0.00,
  total_entregas    INT UNSIGNED    NOT NULL DEFAULT 0,
  ativo             TINYINT(1)      NOT NULL DEFAULT 1,
  CONSTRAINT pk_entregadores       PRIMARY KEY (id),
  CONSTRAINT uq_entregadores_email UNIQUE (email),
  CONSTRAINT uq_entregadores_cpf   UNIQUE (cpf),
  CONSTRAINT uq_entregadores_cnh   UNIQUE (cnh),
  CONSTRAINT fk_ent_endereco       FOREIGN KEY (endereco_id) REFERENCES enderecos (id)
             ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Entregadores parceiros da plataforma (RF02)';

CREATE INDEX idx_ent_cpf          ON entregadores (cpf);
CREATE INDEX idx_ent_disponivel   ON entregadores (disponivel, ativo);

-- 5. RESTAURANTES  (RF03)

CREATE TABLE restaurantes (
  id               INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  nome             VARCHAR(150)    NOT NULL,
  cnpj             CHAR(14)        NOT NULL,  -- somente dígitos
  email            VARCHAR(200)    NOT NULL,
  telefone         VARCHAR(20)     NOT NULL,
  descricao        TEXT                     DEFAULT NULL,
  categoria        VARCHAR(80)     NOT NULL,
  endereco_id      INT UNSIGNED             DEFAULT NULL,
  taxa_entrega     DECIMAL(8,2)    NOT NULL DEFAULT 0.00,
  tempo_entrega_min INT UNSIGNED   NOT NULL DEFAULT 30,
  avaliacao_media  DECIMAL(3,2)    NOT NULL DEFAULT 0.00,
  ativo            TINYINT(1)      NOT NULL DEFAULT 1,
  data_cadastro    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_restaurantes       PRIMARY KEY (id),
  CONSTRAINT uq_restaurantes_cnpj  UNIQUE (cnpj),
  CONSTRAINT uq_restaurantes_email UNIQUE (email),
  CONSTRAINT fk_rest_endereco      FOREIGN KEY (endereco_id) REFERENCES enderecos (id)
             ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Restaurantes parceiros da plataforma (RF03)';

CREATE INDEX idx_rest_cnpj      ON restaurantes (cnpj);
CREATE INDEX idx_rest_categoria ON restaurantes (categoria);
CREATE INDEX idx_rest_ativo     ON restaurantes (ativo);


-- 6. CATEGORIAS DE PRODUTO

CREATE TABLE categorias_produto (
  id        INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  nome      VARCHAR(100)  NOT NULL,
  descricao VARCHAR(255)           DEFAULT NULL,
  ativo     TINYINT(1)    NOT NULL DEFAULT 1,
  criado_em TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_cat_produto        PRIMARY KEY (id),
  CONSTRAINT uq_cat_produto_nome   UNIQUE (nome)
) ENGINE=InnoDB COMMENT='Categorias dos itens do cardápio';


-- 7. PRODUTOS / CARDÁPIO  (RF03)

CREATE TABLE produtos (
  id             INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  restaurante_id INT UNSIGNED    NOT NULL,
  categoria_id   INT UNSIGNED             DEFAULT NULL,
  nome           VARCHAR(150)    NOT NULL,
  descricao      TEXT                     DEFAULT NULL,
  preco          DECIMAL(10,2)   NOT NULL,
  imagem_url     VARCHAR(500)             DEFAULT NULL,
  ativo          TINYINT(1)      NOT NULL DEFAULT 1,
  data_cadastro  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_produtos         PRIMARY KEY (id),
  CONSTRAINT fk_prod_restaurante FOREIGN KEY (restaurante_id) REFERENCES restaurantes (id)
             ON DELETE CASCADE  ON UPDATE CASCADE,
  CONSTRAINT fk_prod_categoria   FOREIGN KEY (categoria_id)   REFERENCES categorias_produto (id)
             ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT chk_preco_positivo  CHECK (preco > 0)
) ENGINE=InnoDB COMMENT='Cardápio dos restaurantes (RF03)';

CREATE INDEX idx_prod_restaurante ON produtos (restaurante_id);
CREATE INDEX idx_prod_categoria   ON produtos (categoria_id);
CREATE INDEX idx_prod_ativo       ON produtos (ativo);


-- 8. ESTOQUE  (RF04)

CREATE TABLE estoque (
  id                  INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  produto_id          INT UNSIGNED  NOT NULL,
  quantidade          INT           NOT NULL DEFAULT 0,
  quantidade_minima   INT           NOT NULL DEFAULT 5,
  ultima_atualizacao  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
                                    ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT pk_estoque              PRIMARY KEY (id),
  CONSTRAINT uq_estoque_produto      UNIQUE (produto_id),
  CONSTRAINT fk_est_produto          FOREIGN KEY (produto_id) REFERENCES produtos (id)
             ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT chk_qtd_nao_negativa    CHECK (quantidade >= 0)
) ENGINE=InnoDB COMMENT='Controle de estoque por item (RF04)';


-- 9. TAXAS  (RF06)

CREATE TABLE taxas (
  id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  nome       VARCHAR(100)    NOT NULL,
  tipo       ENUM('entrega','servico','cancelamento')
                             NOT NULL,
  valor      DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  percentual DECIMAL(5,2)    NOT NULL DEFAULT 0.00,
  descricao  VARCHAR(255)             DEFAULT NULL,
  ativo      TINYINT(1)      NOT NULL DEFAULT 1,
  criado_em  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_taxas PRIMARY KEY (id)
) ENGINE=InnoDB COMMENT='Taxas de entrega, serviço e cancelamento (RF06)';

CREATE INDEX idx_taxas_tipo  ON taxas (tipo, ativo);

-- 10. PEDIDOS  (RF05)

CREATE TABLE pedidos (
  id                   INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  usuario_id           INT UNSIGNED    NOT NULL,
  restaurante_id       INT UNSIGNED    NOT NULL,
  entregador_id        INT UNSIGNED             DEFAULT NULL,
  endereco_entrega_id  INT UNSIGNED    NOT NULL,
  status               ENUM('pendente','confirmado','preparando','pronto',
                            'coletado','em_rota','entregue','cancelado')
                                        NOT NULL DEFAULT 'pendente',
  valor_subtotal       DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  taxa_entrega         DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  taxa_servico         DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  taxa_cancelamento    DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  valor_total          DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  observacoes          TEXT                     DEFAULT NULL,
  forma_pagamento      ENUM('dinheiro','cartao_credito','cartao_debito',
                            'pix','vale_refeicao')
                                        NOT NULL DEFAULT 'pix',
  data_pedido          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_confirmacao     TIMESTAMP                DEFAULT NULL,
  data_entrega         TIMESTAMP                DEFAULT NULL,
  CONSTRAINT pk_pedidos          PRIMARY KEY (id),
  CONSTRAINT fk_ped_usuario      FOREIGN KEY (usuario_id)          REFERENCES usuarios    (id),
  CONSTRAINT fk_ped_restaurante  FOREIGN KEY (restaurante_id)      REFERENCES restaurantes(id),
  CONSTRAINT fk_ped_entregador   FOREIGN KEY (entregador_id)       REFERENCES entregadores(id)
             ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT fk_ped_endereco     FOREIGN KEY (endereco_entrega_id) REFERENCES enderecos   (id)
) ENGINE=InnoDB COMMENT='Pedidos realizados pelos clientes (RF05)';

-- RNF04: índices por data e região (via restaurante)
CREATE INDEX idx_ped_usuario      ON pedidos (usuario_id);
CREATE INDEX idx_ped_restaurante  ON pedidos (restaurante_id);
CREATE INDEX idx_ped_entregador   ON pedidos (entregador_id);
CREATE INDEX idx_ped_status       ON pedidos (status);
CREATE INDEX idx_ped_data         ON pedidos (data_pedido);   -- RNF04


-- 11. ITENS DO PEDIDO  (RF05)

CREATE TABLE itens_pedido (
  id              INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  pedido_id       INT UNSIGNED    NOT NULL,
  produto_id      INT UNSIGNED    NOT NULL,
  quantidade      INT UNSIGNED    NOT NULL DEFAULT 1,
  preco_unitario  DECIMAL(10,2)   NOT NULL,
  subtotal        DECIMAL(10,2)   NOT NULL,
  observacoes     VARCHAR(255)             DEFAULT NULL,
  CONSTRAINT pk_itens_pedido     PRIMARY KEY (id),
  CONSTRAINT fk_ip_pedido        FOREIGN KEY (pedido_id)  REFERENCES pedidos  (id)
             ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ip_produto       FOREIGN KEY (produto_id) REFERENCES produtos (id),
  CONSTRAINT chk_qtd_item        CHECK (quantidade > 0)
) ENGINE=InnoDB COMMENT='Itens que compõem cada pedido (RF05)';

CREATE INDEX idx_ip_pedido   ON itens_pedido (pedido_id);
CREATE INDEX idx_ip_produto  ON itens_pedido (produto_id);


-- 12. STATUS / RASTREAMENTO DE ENTREGA  (RF08)

CREATE TABLE status_entrega (
  id         INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  pedido_id  INT UNSIGNED    NOT NULL,
  status     VARCHAR(80)     NOT NULL,
  descricao  VARCHAR(255)             DEFAULT NULL,
  latitude   DECIMAL(10,7)            DEFAULT NULL,
  longitude  DECIMAL(10,7)            DEFAULT NULL,
  data_hora  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_status_entrega  PRIMARY KEY (id),
  CONSTRAINT fk_se_pedido       FOREIGN KEY (pedido_id) REFERENCES pedidos (id)
             ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Rastreamento do ciclo de vida de cada entrega (RF08)';

CREATE INDEX idx_se_pedido ON status_entrega (pedido_id);
CREATE INDEX idx_se_data   ON status_entrega (data_hora);  -- RNF04


-- 13. FAQ  (RF07)

CREATE TABLE faq (
  id               INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  pergunta         VARCHAR(500)    NOT NULL,
  resposta         TEXT            NOT NULL,
  categoria        VARCHAR(100)    NOT NULL DEFAULT 'Geral',
  ativo            TINYINT(1)      NOT NULL DEFAULT 1,
  visualizacoes    INT UNSIGNED    NOT NULL DEFAULT 0,
  data_criacao     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_atualizacao TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
                                   ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT pk_faq PRIMARY KEY (id)
) ENGINE=InnoDB COMMENT='Perguntas frequentes do SAC (RF07)';

CREATE INDEX idx_faq_categoria ON faq (categoria, ativo);


-- 14. RECLAMAÇÕES / SAC  (RF07)

CREATE TABLE reclamacoes (
  id              INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  usuario_id      INT UNSIGNED    NOT NULL,
  pedido_id       INT UNSIGNED             DEFAULT NULL,
  titulo          VARCHAR(200)    NOT NULL,
  descricao       TEXT            NOT NULL,
  status          ENUM('aberta','em_analise','resolvida','encerrada')
                                  NOT NULL DEFAULT 'aberta',
  resposta        TEXT                     DEFAULT NULL,
  prioridade      ENUM('baixa','media','alta','critica')
                                  NOT NULL DEFAULT 'media',
  data_abertura   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_resolucao  TIMESTAMP                DEFAULT NULL,
  CONSTRAINT pk_reclamacoes    PRIMARY KEY (id),
  CONSTRAINT fk_rec_usuario    FOREIGN KEY (usuario_id) REFERENCES usuarios (id),
  CONSTRAINT fk_rec_pedido     FOREIGN KEY (pedido_id)  REFERENCES pedidos  (id)
             ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB COMMENT='Central de reclamações e SAC (RF07)';

CREATE INDEX idx_rec_usuario  ON reclamacoes (usuario_id);
CREATE INDEX idx_rec_status   ON reclamacoes (status);
CREATE INDEX idx_rec_data     ON reclamacoes (data_abertura);  -- RNF04


-- 15. HISTÓRICO / AUDITORIA DE PEDIDOS  (RNF05)

CREATE TABLE historico_pedidos (
  id                INT UNSIGNED    NOT NULL AUTO_INCREMENT,
  pedido_id         INT UNSIGNED    NOT NULL,
  usuario_id        INT UNSIGNED             DEFAULT NULL,
  restaurante_id    INT UNSIGNED             DEFAULT NULL,
  entregador_id     INT UNSIGNED             DEFAULT NULL,
  status_anterior   VARCHAR(50)              DEFAULT NULL,
  status_novo       VARCHAR(50)     NOT NULL,
  valor_subtotal    DECIMAL(10,2)            DEFAULT NULL,
  taxa_entrega      DECIMAL(10,2)            DEFAULT NULL,
  taxa_servico      DECIMAL(10,2)            DEFAULT NULL,
  taxa_cancelamento DECIMAL(10,2)            DEFAULT NULL,
  valor_total       DECIMAL(10,2)            DEFAULT NULL,
  forma_pagamento   VARCHAR(50)              DEFAULT NULL,
  observacoes       TEXT                     DEFAULT NULL,
  tipo_operacao     ENUM('INSERT','UPDATE','DELETE')
                                    NOT NULL DEFAULT 'INSERT',
  usuario_bd        VARCHAR(100)    NOT NULL DEFAULT 'sistema',
  data_alteracao    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_historico PRIMARY KEY (id)
  -- Sem FK em pedido_id intencional: auditoria deve sobreviver a DELETEs
) ENGINE=InnoDB COMMENT='Espelho de auditoria de pedidos – RNF05';

CREATE INDEX idx_hist_pedido  ON historico_pedidos (pedido_id);
CREATE INDEX idx_hist_data    ON historico_pedidos (data_alteracao);
CREATE INDEX idx_hist_tipo    ON historico_pedidos (tipo_operacao);

-- FIM DO DDL


SHOW TABLES;
