
USE delivery_db;

DROP PROCEDURE IF EXISTS sp_cadastrarCliente;
DROP PROCEDURE IF EXISTS sp_cadastrarEntregador;
DROP PROCEDURE IF EXISTS sp_cadastrarProduto;
DROP PROCEDURE IF EXISTS sp_cadastrarPedido;

DELIMITER $$


CREATE PROCEDURE sp_cadastrarCliente(
  IN  p_nome         VARCHAR(150),
  IN  p_email        VARCHAR(200),
  IN  p_senha        VARCHAR(255),
  IN  p_cpf          VARCHAR(11),
  IN  p_telefone     VARCHAR(20),
  IN  p_nascimento   DATE,
  IN  p_logradouro   VARCHAR(200),
  IN  p_numero       VARCHAR(20),
  IN  p_complemento  VARCHAR(100),
  IN  p_bairro       VARCHAR(100),
  IN  p_cidade       VARCHAR(100),
  IN  p_estado       CHAR(2),
  IN  p_cep          CHAR(8),
  IN  p_regiao_id    INT UNSIGNED,
  OUT p_novo_id      INT UNSIGNED
)
BEGIN
  -- Variáveis locais
  DECLARE v_endereco_id INT UNSIGNED DEFAULT NULL;
  DECLARE v_senha_hash  VARCHAR(255);
  DECLARE v_cpf_fmt     VARCHAR(14);

  -- Handler para erros de integridade (chave duplicada, etc.)
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_novo_id = 0;
    RESIGNAL;
  END;

  -- ── Validações de negócio ─────────────────────────────────────────────────

  -- 1. Nome obrigatório
  IF p_nome IS NULL OR TRIM(p_nome) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarCliente: nome é obrigatório.';
  END IF;

  -- 2. E-mail obrigatório e formato básico
  IF p_email IS NULL OR p_email NOT LIKE '%@%.%' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarCliente: e-mail inválido.';
  END IF;

  -- 3. CPF deve conter exatamente 11 dígitos numéricos
  SET v_cpf_fmt = fn_formatarCPF(p_cpf);
  IF v_cpf_fmt IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarCliente: CPF inválido (informe 11 dígitos numéricos).';
  END IF;

  -- 4. Força da senha via fn_validarSenha (RNF02)
  IF fn_validarSenha(p_senha) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarCliente: senha fraca. Use 8+ chars, maiúscula, minúscula, número e símbolo.';
  END IF;

  -- ── Início da transação ───────────────────────────────────────────────────
  START TRANSACTION;

    -- 5. Criar endereço se os campos básicos forem fornecidos
    IF p_logradouro IS NOT NULL AND p_bairro IS NOT NULL THEN
      INSERT INTO enderecos (logradouro, numero, complemento, bairro, cidade, estado, cep, regiao_id)
      VALUES (p_logradouro, p_numero, p_complemento, p_bairro, p_cidade, p_estado, p_cep, p_regiao_id);
      SET v_endereco_id = LAST_INSERT_ID();
    END IF;

    -- 6. Criptografar senha (RNF02)
    SET v_senha_hash = fn_encriptarSenha(p_senha);

    -- 7. Inserir usuário
    INSERT INTO usuarios (nome, email, senha_hash, cpf, telefone, data_nascimento, endereco_id)
    VALUES (TRIM(p_nome), LOWER(TRIM(p_email)), v_senha_hash,
            p_cpf, p_telefone, p_nascimento, v_endereco_id);

    SET p_novo_id = LAST_INSERT_ID();

  COMMIT;

  SELECT CONCAT('Cliente cadastrado com sucesso! ID: ', p_novo_id,
                ' | CPF: ', v_cpf_fmt) AS mensagem;
END$$



CREATE PROCEDURE sp_cadastrarEntregador(
  IN  p_nome          VARCHAR(150),
  IN  p_email         VARCHAR(200),
  IN  p_senha         VARCHAR(255),
  IN  p_cpf           VARCHAR(11),
  IN  p_cnh           VARCHAR(20),
  IN  p_telefone      VARCHAR(20),
  IN  p_tipo_veiculo  ENUM('bicicleta','moto','carro','van'),
  IN  p_placa_veiculo VARCHAR(10),
  IN  p_logradouro    VARCHAR(200),
  IN  p_numero        VARCHAR(20),
  IN  p_complemento   VARCHAR(100),
  IN  p_bairro        VARCHAR(100),
  IN  p_cidade        VARCHAR(100),
  IN  p_estado        CHAR(2),
  IN  p_cep           CHAR(8),
  IN  p_regiao_id     INT UNSIGNED,
  OUT p_novo_id       INT UNSIGNED
)
BEGIN
  DECLARE v_endereco_id INT UNSIGNED DEFAULT NULL;
  DECLARE v_senha_hash  VARCHAR(255);
  DECLARE v_cpf_fmt     VARCHAR(14);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_novo_id = 0;
    RESIGNAL;
  END;

  -- ── Validações ────────────────────────────────────────────────────────────

  IF p_nome IS NULL OR TRIM(p_nome) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: nome é obrigatório.';
  END IF;

  IF p_email IS NULL OR p_email NOT LIKE '%@%.%' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: e-mail inválido.';
  END IF;

  -- Formatar e validar CPF
  SET v_cpf_fmt = fn_formatarCPF(p_cpf);
  IF v_cpf_fmt IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: CPF inválido (informe 11 dígitos numéricos).';
  END IF;

  -- CNH obrigatória
  IF p_cnh IS NULL OR TRIM(p_cnh) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: CNH é obrigatória.';
  END IF;

  -- Telefone obrigatório para entregadores
  IF p_telefone IS NULL OR TRIM(p_telefone) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: telefone é obrigatório.';
  END IF;

  -- Veículos motorizados precisam de placa
  IF p_tipo_veiculo IN ('moto','carro','van') AND (p_placa_veiculo IS NULL OR TRIM(p_placa_veiculo) = '') THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: placa é obrigatória para veículos motorizados.';
  END IF;

  -- Força da senha
  IF fn_validarSenha(p_senha) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarEntregador: senha fraca. Use 8+ chars, maiúscula, minúscula, número e símbolo.';
  END IF;

  -- ── Transação ─────────────────────────────────────────────────────────────
  START TRANSACTION;

    IF p_logradouro IS NOT NULL AND p_bairro IS NOT NULL THEN
      INSERT INTO enderecos (logradouro, numero, complemento, bairro, cidade, estado, cep, regiao_id)
      VALUES (p_logradouro, p_numero, p_complemento, p_bairro, p_cidade, p_estado, p_cep, p_regiao_id);
      SET v_endereco_id = LAST_INSERT_ID();
    END IF;

    SET v_senha_hash = fn_encriptarSenha(p_senha);

    INSERT INTO entregadores
      (nome, email, senha_hash, cpf, cnh, telefone, tipo_veiculo, placa_veiculo, endereco_id)
    VALUES
      (TRIM(p_nome), LOWER(TRIM(p_email)), v_senha_hash,
       p_cpf, UPPER(TRIM(p_cnh)), p_telefone,
       p_tipo_veiculo, UPPER(p_placa_veiculo), v_endereco_id);

    SET p_novo_id = LAST_INSERT_ID();

  COMMIT;

  SELECT CONCAT('Entregador cadastrado com sucesso! ID: ', p_novo_id,
                ' | CPF: ', v_cpf_fmt,
                ' | Veículo: ', p_tipo_veiculo) AS mensagem;
END$$



CREATE PROCEDURE sp_cadastrarProduto(
  IN  p_restaurante_id  INT UNSIGNED,
  IN  p_categoria_id    INT UNSIGNED,
  IN  p_nome            VARCHAR(150),
  IN  p_descricao       TEXT,
  IN  p_preco           DECIMAL(10,2),
  IN  p_imagem_url      VARCHAR(500),
  IN  p_estoque_inicial INT,
  IN  p_estoque_minimo  INT,
  OUT p_novo_id         INT UNSIGNED
)
BEGIN
  DECLARE v_rest_ativo    TINYINT(1) DEFAULT 0;
  DECLARE v_cat_ativa     TINYINT(1) DEFAULT 0;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_novo_id = 0;
    RESIGNAL;
  END;

  -- ── Validações ────────────────────────────────────────────────────────────

  -- Nome obrigatório
  IF p_nome IS NULL OR TRIM(p_nome) = '' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarProduto: nome do produto é obrigatório.';
  END IF;

  -- Preço deve ser positivo
  IF p_preco IS NULL OR p_preco <= 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarProduto: preço deve ser maior que zero.';
  END IF;

  -- Restaurante deve existir e estar ativo
  SELECT ativo INTO v_rest_ativo
  FROM   restaurantes
  WHERE  id = p_restaurante_id
  LIMIT  1;

  IF v_rest_ativo IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarProduto: restaurante não encontrado.';
  END IF;

  IF v_rest_ativo = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarProduto: restaurante inativo. Não é possível cadastrar produto.';
  END IF;

  -- Categoria deve existir e estar ativa (se informada)
  IF p_categoria_id IS NOT NULL THEN
    SELECT ativo INTO v_cat_ativa
    FROM   categorias_produto
    WHERE  id = p_categoria_id
    LIMIT  1;

    IF v_cat_ativa IS NULL THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'sp_cadastrarProduto: categoria não encontrada.';
    END IF;

    IF v_cat_ativa = 0 THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'sp_cadastrarProduto: categoria inativa.';
    END IF;
  END IF;

  -- Estoque inicial não pode ser negativo
  IF p_estoque_inicial < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarProduto: estoque inicial não pode ser negativo.';
  END IF;

  -- ── Transação ─────────────────────────────────────────────────────────────
  START TRANSACTION;

    INSERT INTO produtos (restaurante_id, categoria_id, nome, descricao, preco, imagem_url)
    VALUES (p_restaurante_id, p_categoria_id, TRIM(p_nome),
            p_descricao, p_preco, p_imagem_url);

    SET p_novo_id = LAST_INSERT_ID();

    -- Inicializar registro de estoque automaticamente (RF04)
    INSERT INTO estoque (produto_id, quantidade, quantidade_minima)
    VALUES (p_novo_id,
            IFNULL(p_estoque_inicial, 0),
            IFNULL(p_estoque_minimo,  5));

  COMMIT;

  SELECT CONCAT('Produto cadastrado com sucesso! ID: ',   p_novo_id,
                ' | Preço: R$ ', FORMAT(p_preco, 2, 'pt_BR'),
                ' | Estoque inicial: ', IFNULL(p_estoque_inicial, 0)) AS mensagem;
END$$



CREATE PROCEDURE sp_cadastrarPedido(
  IN  p_usuario_id          INT UNSIGNED,
  IN  p_restaurante_id      INT UNSIGNED,
  IN  p_endereco_entrega_id INT UNSIGNED,
  IN  p_forma_pagamento     ENUM('dinheiro','cartao_credito','cartao_debito','pix','vale_refeicao'),
  IN  p_observacoes         TEXT,
  IN  p_itens_json          JSON,
  OUT p_novo_pedido_id      INT UNSIGNED
)
BEGIN
  -- ── Variáveis de controle ─────────────────────────────────────────────────
  DECLARE v_total_itens       INT      DEFAULT 0;
  DECLARE v_idx               INT      DEFAULT 0;
  DECLARE v_produto_id        INT UNSIGNED;
  DECLARE v_quantidade        INT UNSIGNED;
  DECLARE v_preco_unit        DECIMAL(10,2);
  DECLARE v_subtotal_item     DECIMAL(10,2);
  DECLARE v_estoque_disp      INT      DEFAULT 0;
  DECLARE v_subtotal          DECIMAL(10,2) DEFAULT 0.00;
  DECLARE v_taxa_entrega      DECIMAL(10,2) DEFAULT 0.00;
  DECLARE v_taxa_servico      DECIMAL(10,2) DEFAULT 0.00;
  DECLARE v_valor_total       DECIMAL(10,2) DEFAULT 0.00;
  DECLARE v_rest_ativo        TINYINT(1)    DEFAULT 0;
  DECLARE v_usr_ativo         TINYINT(1)    DEFAULT 0;
  DECLARE v_rest_taxa_entrega DECIMAL(8,2)  DEFAULT 0.00;
  DECLARE v_prod_nome         VARCHAR(150);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_novo_pedido_id = 0;
    RESIGNAL;
  END;

  -- ── Validações de cabeçalho ───────────────────────────────────────────────

  -- Usuário ativo
  SELECT ativo INTO v_usr_ativo
  FROM   usuarios WHERE id = p_usuario_id LIMIT 1;

  IF v_usr_ativo IS NULL OR v_usr_ativo = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarPedido: usuário inativo ou não encontrado.';
  END IF;

  -- Restaurante ativo
  SELECT ativo, taxa_entrega
  INTO   v_rest_ativo, v_rest_taxa_entrega
  FROM   restaurantes WHERE id = p_restaurante_id LIMIT 1;

  IF v_rest_ativo IS NULL OR v_rest_ativo = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarPedido: restaurante inativo ou não encontrado.';
  END IF;

  -- JSON de itens não pode ser nulo ou array vazio
  IF p_itens_json IS NULL OR JSON_LENGTH(p_itens_json) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sp_cadastrarPedido: o pedido deve conter pelo menos um item.';
  END IF;

  SET v_total_itens = JSON_LENGTH(p_itens_json);

  -- ── Pré-validação de estoque (antes de abrir transação) ───────────────────
  SET v_idx = 0;
  WHILE v_idx < v_total_itens DO

    SET v_produto_id  = JSON_UNQUOTE(JSON_EXTRACT(p_itens_json, CONCAT('$[', v_idx, '].produto_id')));
    SET v_quantidade  = JSON_UNQUOTE(JSON_EXTRACT(p_itens_json, CONCAT('$[', v_idx, '].quantidade')));

    -- Buscar preço e nome do produto
    SELECT preco, nome INTO v_preco_unit, v_prod_nome
    FROM   produtos
    WHERE  id = v_produto_id AND ativo = 1 AND restaurante_id = p_restaurante_id
    LIMIT  1;

    IF v_preco_unit IS NULL THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'sp_cadastrarPedido: produto não encontrado ou inativo neste restaurante.';
    END IF;

    -- Verificar estoque (RF04)
    SELECT quantidade INTO v_estoque_disp
    FROM   estoque
    WHERE  produto_id = v_produto_id
    LIMIT  1;

    IF v_estoque_disp IS NULL OR v_estoque_disp < v_quantidade THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'sp_cadastrarPedido: estoque insuficiente para um ou mais itens.';
    END IF;

    -- Acumular subtotal
    SET v_subtotal = v_subtotal + (v_preco_unit * v_quantidade);

    SET v_idx = v_idx + 1;
  END WHILE;

  -- ── Cálculo de taxas (RF06) ───────────────────────────────────────────────
  SET v_taxa_entrega = v_rest_taxa_entrega;   -- taxa do restaurante
  SET v_taxa_servico = 2.00;                  -- taxa fixa de serviço da plataforma
  SET v_valor_total  = v_subtotal + v_taxa_entrega + v_taxa_servico;

  -- ── Transação principal ───────────────────────────────────────────────────
  START TRANSACTION;

    -- Inserir pedido
    INSERT INTO pedidos
      (usuario_id, restaurante_id, endereco_entrega_id,
       forma_pagamento, observacoes,
       valor_subtotal, taxa_entrega, taxa_servico, valor_total,
       status)
    VALUES
      (p_usuario_id, p_restaurante_id, p_endereco_entrega_id,
       p_forma_pagamento, p_observacoes,
       v_subtotal, v_taxa_entrega, v_taxa_servico, v_valor_total,
       'pendente');

    SET p_novo_pedido_id = LAST_INSERT_ID();

    -- Inserir itens e decrementar estoque
    SET v_idx = 0;
    WHILE v_idx < v_total_itens DO

      SET v_produto_id = JSON_UNQUOTE(JSON_EXTRACT(p_itens_json, CONCAT('$[', v_idx, '].produto_id')));
      SET v_quantidade = JSON_UNQUOTE(JSON_EXTRACT(p_itens_json, CONCAT('$[', v_idx, '].quantidade')));

      SELECT preco INTO v_preco_unit
      FROM   produtos WHERE id = v_produto_id LIMIT 1;

      SET v_subtotal_item = v_preco_unit * v_quantidade;

      INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario, subtotal)
      VALUES (p_novo_pedido_id, v_produto_id, v_quantidade, v_preco_unit, v_subtotal_item);

      -- Decrementar estoque (RF04)
      UPDATE estoque
      SET    quantidade = quantidade - v_quantidade
      WHERE  produto_id = v_produto_id;

      SET v_idx = v_idx + 1;
    END WHILE;

    -- Registrar primeiro evento de rastreamento (RF08)
    INSERT INTO status_entrega (pedido_id, status, descricao)
    VALUES (p_novo_pedido_id, 'pendente', 'Pedido recebido pela plataforma, aguardando confirmação do restaurante.');

  COMMIT;

  SELECT CONCAT('Pedido criado com sucesso! ID: ',  p_novo_pedido_id,
                ' | Subtotal: R$ ',   FORMAT(v_subtotal,     2, 'pt_BR'),
                ' | Taxa entrega: R$ ', FORMAT(v_taxa_entrega, 2, 'pt_BR'),
                ' | Taxa serviço: R$ ', FORMAT(v_taxa_servico, 2, 'pt_BR'),
                ' | TOTAL: R$ ',      FORMAT(v_valor_total,   2, 'pt_BR')) AS mensagem;
END$$

DELIMITER ;



-- daqui pra cima script -- 



-- ── Teste sp_cadastrarPedido ──────────────────────────────────────────────────
CALL sp_cadastrarPedido(
  1,      -- usuario_id
  1,      -- restaurante_id
  1,      -- endereco_entrega_id
  'pix',  -- forma_pagamento
  'Sem cebola, por favor.',  -- observacoes
  '[{"produto_id": 1, "quantidade": 1}, {"produto_id": 2, "quantidade": 2}]', -- itens JSON
  @novo_pedido_id
);
SELECT @novo_pedido_id AS id_pedido_criado;


-- ESSE AQUI
SELECT * FROM pedidos WHERE id = @novo_pedido_id;











-- TESTES DAS PROCEDURES

-- ── Teste sp_cadastrarCliente ─────────────────────────────────────────────────
CALL sp_cadastrarCliente(
  'Valentina Teste Silva',   -- nome
  'valentina.teste@email.com',-- email
  'Val@Secure9',             -- senha (válida)
  '55566677788',             -- cpf (11 dígitos)
  '11988880001',             -- telefone
  '2000-06-15',              -- nascimento
  'Rua das Flores',          -- logradouro
  '100',                     -- numero
  'Casa 1',                  -- complemento
  'Jardim Europa',           -- bairro
  'São Paulo',               -- cidade
  'SP',                      -- estado
  '01452000',                -- cep
  2,                         -- regiao_id
  @novo_cliente_id           -- OUT
);
SELECT @novo_cliente_id AS id_cliente_criado;

-- ── Teste sp_cadastrarEntregador ──────────────────────────────────────────────
CALL sp_cadastrarEntregador(
  'Wellington Teste Rocha',
  'wellington.teste@motoboy.com',
  'Rider@Safe5',
  '66677788899',
  'CNH99999990',
  '11988880002',
  'moto',
  'ZZZ9Z99',
  'Av. Brasil',
  '500',
  NULL,
  'Centro',
  'São Paulo',
  'SP',
  '01310100',
  1,
  @novo_entregador_id
);
SELECT @novo_entregador_id AS id_entregador_criado;

-- ── Teste sp_cadastrarProduto ─────────────────────────────────────────────────
CALL sp_cadastrarProduto(
  1,                          -- restaurante_id (Sabor do Chef – ativo)
  8,                          -- categoria_id   (Sobremesas)
  'Petit Gâteau',             -- nome
  'Bolinho quente com sorvete de creme e calda de chocolate', -- descricao
  35.90,                      -- preco
  NULL,                       -- imagem_url
  20,                         -- estoque_inicial
  3,                          -- estoque_minimo
  @novo_produto_id
);
SELECT @novo_produto_id AS id_produto_criado;



















-- Verificar estoque decrementado após pedido
SELECT p.nome, e.quantidade AS estoque_atual
FROM   estoque e
JOIN   produtos p ON p.id = e.produto_id
WHERE  e.produto_id IN (1, 2);

SELECT produto_id, quantidade FROM estoque WHERE produto_id IN (1, 2);

-- FIM DAS PROCEDURES

