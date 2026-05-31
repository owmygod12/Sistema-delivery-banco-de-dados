
USE delivery_db;

DROP TRIGGER IF EXISTS tg_auditoria_pedido_insert;
DROP TRIGGER IF EXISTS tg_auditoria_pedido_update;
DROP TRIGGER IF EXISTS tg_auditoria_pedido_delete;
DROP TRIGGER IF EXISTS tg_estoque_alerta_minimo;
DROP TRIGGER IF EXISTS tg_status_entrega_sync;

DELIMITER $$

CREATE TRIGGER tg_auditoria_pedido_insert
AFTER INSERT ON pedidos
FOR EACH ROW
BEGIN
  INSERT INTO historico_pedidos (
    pedido_id,
    usuario_id,
    restaurante_id,
    entregador_id,
    status_anterior,
    status_novo,
    valor_subtotal,
    taxa_entrega,
    taxa_servico,
    taxa_cancelamento,
    valor_total,
    forma_pagamento,
    observacoes,
    tipo_operacao,
    usuario_bd,
    data_alteracao
  ) VALUES (
    NEW.id,
    NEW.usuario_id,
    NEW.restaurante_id,
    NEW.entregador_id,
    NULL,                      
    NEW.status,
    NEW.valor_subtotal,
    NEW.taxa_entrega,
    NEW.taxa_servico,
    NEW.taxa_cancelamento,
    NEW.valor_total,
    NEW.forma_pagamento,
    NEW.observacoes,
    'INSERT',
    USER(),                  
    NOW()
  );
END$$



CREATE TRIGGER tg_auditoria_pedido_update
AFTER UPDATE ON pedidos
FOR EACH ROW
BEGIN
  -- Só grava se houve alteração real em campos relevantes
  IF OLD.status            <> NEW.status            OR
     OLD.entregador_id     <=> NEW.entregador_id = 0 OR
     OLD.valor_total       <> NEW.valor_total        OR
     OLD.taxa_cancelamento <> NEW.taxa_cancelamento  OR
     OLD.forma_pagamento   <> NEW.forma_pagamento
  THEN
    INSERT INTO historico_pedidos (
      pedido_id,
      usuario_id,
      restaurante_id,
      entregador_id,
      status_anterior,
      status_novo,
      valor_subtotal,
      taxa_entrega,
      taxa_servico,
      taxa_cancelamento,
      valor_total,
      forma_pagamento,
      observacoes,
      tipo_operacao,
      usuario_bd,
      data_alteracao
    ) VALUES (
      NEW.id,
      NEW.usuario_id,
      NEW.restaurante_id,
      NEW.entregador_id,
      OLD.status,              -- estado anterior
      NEW.status,              -- estado novo
      NEW.valor_subtotal,
      NEW.taxa_entrega,
      NEW.taxa_servico,
      NEW.taxa_cancelamento,
      NEW.valor_total,
      NEW.forma_pagamento,
      NEW.observacoes,
      'UPDATE',
      USER(),
      NOW()
    );
  END IF;
END$$



CREATE TRIGGER tg_auditoria_pedido_delete
BEFORE DELETE ON pedidos
FOR EACH ROW
BEGIN
  INSERT INTO historico_pedidos (
    pedido_id,
    usuario_id,
    restaurante_id,
    entregador_id,
    status_anterior,
    status_novo,
    valor_subtotal,
    taxa_entrega,
    taxa_servico,
    taxa_cancelamento,
    valor_total,
    forma_pagamento,
    observacoes,
    tipo_operacao,
    usuario_bd,
    data_alteracao
  ) VALUES (
    OLD.id,
    OLD.usuario_id,
    OLD.restaurante_id,
    OLD.entregador_id,
    OLD.status,
    'DELETADO',
    OLD.valor_subtotal,
    OLD.taxa_entrega,
    OLD.taxa_servico,
    OLD.taxa_cancelamento,
    OLD.valor_total,
    OLD.forma_pagamento,
    OLD.observacoes,
    'DELETE',
    USER(),
    NOW()
  );
END$$



CREATE TRIGGER tg_estoque_alerta_minimo
AFTER UPDATE ON estoque
FOR EACH ROW
BEGIN
  DECLARE v_produto_nome VARCHAR(150) DEFAULT 'Produto desconhecido';

  IF NEW.quantidade < NEW.quantidade_minima THEN
    -- Registrar em historico_pedidos como log de sistema (pedido_id = 0)
    -- Usamos a tabela de auditoria como "log geral de eventos"
    INSERT INTO historico_pedidos (
      pedido_id,
      status_anterior,
      status_novo,
      observacoes,
      tipo_operacao,
      usuario_bd,
      data_alteracao
    )
    SELECT
      0,
      CONCAT('estoque_ok:', OLD.quantidade),
      CONCAT('estoque_baixo:', NEW.quantidade),
      CONCAT('[ALERTA] Produto ID ', NEW.produto_id,
             ' - "', IFNULL(p.nome, 'N/D'), '"',
             ' abaixo do mínimo. Qtd atual: ', NEW.quantidade,
             ' | Mínimo: ', NEW.quantidade_minima),
      'UPDATE',
      USER(),
      NOW()
    FROM  produtos p
    WHERE p.id = NEW.produto_id
    LIMIT 1;
  END IF;
END$$



CREATE TRIGGER tg_status_entrega_sync
AFTER UPDATE ON pedidos
FOR EACH ROW
BEGIN
  IF OLD.status <> NEW.status THEN
    INSERT INTO status_entrega (pedido_id, status, descricao, data_hora)
    VALUES (
      NEW.id,
      NEW.status,
      CONCAT('Status atualizado de "', OLD.status, '" para "', NEW.status,
             '" por ', USER()),
      NOW()
    );
  END IF;
END$$

DELIMITER ;


-- Inserir um pedido de teste e verificar o espelho no histórico
INSERT INTO pedidos (
  usuario_id, restaurante_id, endereco_entrega_id,
  status, valor_subtotal, taxa_entrega, taxa_servico, valor_total, forma_pagamento
) VALUES (
  3, 3, 3,
  'pendente', 89.90, 6.99, 2.00, 98.89, 'pix'
);

-- Daqui pra cima scprit




-- Demonstração --
-- atualizar status--
UPDATE pedidos
SET status = 'confirmado'
WHERE id = @novo_pedido_id;

-- historico auditoria--
SELECT pedido_id, status_anterior, status_novo, tipo_operacao, data_alteracao
FROM historico_pedidos
WHERE pedido_id = @novo_pedido_id
ORDER BY data_alteracao;

-- ----------------------------------------------------------------------------------------------------------------------------------------------------





-- TESTES DOS TRIGGERS


-- ── Teste tg_auditoria_pedido_insert ─────────────────────────────────────────

-- Verificar registro no histórico (tipo_operacao = 'INSERT')
SELECT hp.id, hp.pedido_id, hp.status_anterior, hp.status_novo,
       hp.valor_total, hp.tipo_operacao, hp.usuario_bd, hp.data_alteracao
FROM   historico_pedidos hp
ORDER  BY hp.data_alteracao DESC
LIMIT  5;


-- ── Teste tg_auditoria_pedido_update ─────────────────────────────────────────
-- Atualizar o status do último pedido inserido e verificar UPDATE no histórico
UPDATE pedidos
SET    status = 'confirmado'
WHERE  id = (SELECT MAX(id) FROM (SELECT id FROM pedidos) AS sub);

SELECT hp.id, hp.pedido_id, hp.status_anterior, hp.status_novo,
       hp.tipo_operacao, hp.data_alteracao
FROM   historico_pedidos hp
WHERE  hp.tipo_operacao = 'UPDATE'
ORDER  BY hp.data_alteracao DESC
LIMIT  3;


-- ── Teste tg_status_entrega_sync ─────────────────────────────────────────────
-- Ver o registro automático em status_entrega após o UPDATE acima
SELECT se.pedido_id, se.status, se.descricao, se.data_hora
FROM   status_entrega se
ORDER  BY se.data_hora DESC
LIMIT  5;


-- ── Teste tg_estoque_alerta_minimo ───────────────────────────────────────────
-- Forçar quantidade abaixo do mínimo no produto 1
UPDATE estoque
SET    quantidade = 1        -- mínimo é 5, portanto alerta será disparado
WHERE  produto_id = 1;

-- Verificar alerta no historico_pedidos (pedido_id = 0)
SELECT hp.pedido_id, hp.status_anterior, hp.status_novo,
       hp.observacoes, hp.data_alteracao
FROM   historico_pedidos hp
WHERE  hp.pedido_id = 0
ORDER  BY hp.data_alteracao DESC
LIMIT  3;

-- Restaurar estoque ao normal
UPDATE estoque SET quantidade = 50 WHERE produto_id = 1;


-- ── Teste tg_auditoria_pedido_delete ─────────────────────────────────────────
-- Deletar pedido de teste e verificar preservação no histórico
-- (busca o pedido inserido no teste acima pelo maior id)
DELETE FROM pedidos
WHERE  id = (SELECT MAX(id) FROM (SELECT id FROM pedidos) AS sub_del);

SELECT hp.id, hp.pedido_id, hp.status_anterior, hp.status_novo,
       hp.tipo_operacao, hp.data_alteracao
FROM   historico_pedidos hp
WHERE  hp.tipo_operacao = 'DELETE'
ORDER  BY hp.data_alteracao DESC
LIMIT  3;


