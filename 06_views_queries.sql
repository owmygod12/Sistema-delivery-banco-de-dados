

USE delivery_db;


DROP VIEW IF EXISTS vw_relatorio_regional;

CREATE VIEW vw_relatorio_regional AS
SELECT
  -- Identificação do pedido
  p.id                                          AS pedido_id,
  p.data_pedido,
  p.status                                      AS status_pedido,

  -- Localização geográfica do restaurante (para filtro regional)
  COALESCE(r_reg.nome,  'Sem Região')           AS regiao_nome,
  COALESCE(r_end.cidade,'Sem Cidade')           AS cidade_restaurante,
  COALESCE(r_end.estado,'??')                   AS estado_restaurante,

  -- Dados do restaurante
  rest.nome                                     AS restaurante_nome,
  rest.categoria                                AS restaurante_categoria,

  -- Dados do cliente
  u.nome                                        AS cliente_nome,

  -- Dados do entregador (pode ser NULL se ainda não atribuído)
  COALESCE(e.nome, 'Não atribuído')             AS entregador_nome,

  -- Dados do item
  prod.nome                                     AS produto_nome,
  COALESCE(cat.nome, 'Sem Categoria')           AS categoria_produto,
  ip.quantidade                                 AS quantidade_item,
  ip.preco_unitario,
  ip.subtotal                                   AS subtotal_item,

  -- Valores financeiros do pedido
  p.valor_subtotal,
  p.taxa_entrega,
  p.taxa_servico,
  p.taxa_cancelamento,
  p.valor_total                                 AS valor_total_pedido,
  p.forma_pagamento

FROM pedidos p

-- Cliente
INNER JOIN usuarios     u    ON u.id   = p.usuario_id

-- Restaurante + endereço do restaurante + região
INNER JOIN restaurantes rest ON rest.id = p.restaurante_id
LEFT  JOIN enderecos    r_end ON r_end.id = rest.endereco_id
LEFT  JOIN regioes      r_reg ON r_reg.id = r_end.regiao_id

-- Entregador (opcional)
LEFT  JOIN entregadores e    ON e.id   = p.entregador_id

-- Itens e produtos
INNER JOIN itens_pedido ip   ON ip.pedido_id  = p.id
INNER JOIN produtos     prod ON prod.id        = ip.produto_id
LEFT  JOIN categorias_produto cat ON cat.id    = prod.categoria_id;



-- demonstração 

SELECT pedido_id, regiao_nome, restaurante_nome, cliente_nome, 
       produto_nome, quantidade_item, valor_total_pedido
FROM vw_relatorio_regional
LIMIT 10;













-- -------------------------------------------------------------------------------------------


-- CONSULTAS DE EXEMPLO SOBRE A VIEW

-- ── 1. Pedidos por região completa 
SELECT regiao_nome, cidade_restaurante, estado_restaurante,
       COUNT(DISTINCT pedido_id) AS total_pedidos,
       ROUND(SUM(valor_total_pedido), 2) AS faturamento_total
FROM   vw_relatorio_regional
GROUP  BY regiao_nome, cidade_restaurante, estado_restaurante
ORDER  BY faturamento_total DESC;




-- ── 2. Pedidos entregues em São Paulo em maio/2025 
SELECT pedido_id, data_pedido, restaurante_nome,
       cliente_nome, produto_nome, quantidade_item,
       valor_total_pedido, forma_pagamento
FROM   vw_relatorio_regional
WHERE  estado_restaurante = 'SP'
  AND  status_pedido      = 'entregue'
  AND  data_pedido BETWEEN '2025-05-01 00:00:00' AND '2025-05-31 23:59:59'
ORDER  BY data_pedido;


-- ── 3. Faturamento por tipo de item (categoria_produto) ──────────────────────
SELECT categoria_produto,
       COUNT(DISTINCT pedido_id)    AS pedidos_com_item,
       SUM(quantidade_item)         AS unidades_vendidas,
       ROUND(SUM(subtotal_item), 2) AS receita_categoria
FROM   vw_relatorio_regional
GROUP  BY categoria_produto
ORDER  BY receita_categoria DESC;


-- ── 4. Pedidos com valor total acima de R$ 100,00 ───────────────────────────
SELECT DISTINCT pedido_id, data_pedido, restaurante_nome,
       cliente_nome, valor_total_pedido, status_pedido
FROM   vw_relatorio_regional
WHERE  valor_total_pedido > 100.00
ORDER  BY valor_total_pedido DESC;


-- ── 5. Ranking de restaurantes por faturamento no período ────────────────────
SELECT restaurante_nome, restaurante_categoria, regiao_nome,
       COUNT(DISTINCT pedido_id) AS total_pedidos,
       ROUND(SUM(subtotal_item), 2) AS faturamento_liquido
FROM   vw_relatorio_regional
WHERE  data_pedido BETWEEN '2025-05-01' AND '2025-05-31 23:59:59'
GROUP  BY restaurante_nome, restaurante_categoria, regiao_nome
ORDER  BY faturamento_liquido DESC
LIMIT  10;


-- ── 6. Pedidos por forma de pagamento ────────────────────────────────────────
SELECT forma_pagamento,
       COUNT(DISTINCT pedido_id) AS qtd_pedidos,
       ROUND(SUM(valor_total_pedido)/COUNT(DISTINCT pedido_id), 2) AS ticket_medio
FROM   vw_relatorio_regional
GROUP  BY forma_pagamento
ORDER  BY qtd_pedidos DESC;


-- ── 7. Itens mais vendidos em todo o sistema ─────────────────────────────────
SELECT produto_nome, categoria_produto, restaurante_nome,
       SUM(quantidade_item)         AS total_unidades,
       ROUND(SUM(subtotal_item), 2) AS receita_total
FROM   vw_relatorio_regional
GROUP  BY produto_nome, categoria_produto, restaurante_nome
ORDER  BY total_unidades DESC
LIMIT  10;


-- ── 8. Consulta completa com todos os filtros combinados ─────────────────────
-- Filtros: região = SP, período = maio/2025, categoria = Prato Principal, valor > 50
SELECT pedido_id, data_pedido, regiao_nome, restaurante_nome,
       cliente_nome, produto_nome, categoria_produto,
       quantidade_item, valor_total_pedido
FROM   vw_relatorio_regional
WHERE  estado_restaurante = 'SP'
  AND  data_pedido BETWEEN '2025-05-01' AND '2025-05-31 23:59:59'
  AND  categoria_produto  = 'Prato Principal'
  AND  valor_total_pedido > 50.00
ORDER  BY data_pedido DESC;



-- CONSULTAS ANALÍTICAS EXTRAS (DIRETO NAS TABELAS)

-- ── 9. Auditoria: histórico completo de um pedido ────────────────────────────
SELECT hp.id, hp.pedido_id, hp.status_anterior, hp.status_novo,
       hp.tipo_operacao, hp.usuario_bd, hp.data_alteracao
FROM   historico_pedidos hp
WHERE  hp.pedido_id = 1
ORDER  BY hp.data_alteracao;


-- ── 10. CPF e CNPJ formatados via functions ───────────────────────────────────
SELECT u.nome,
       fn_formatarCPF(u.cpf) AS cpf_formatado
FROM   usuarios u
LIMIT  5;

SELECT r.nome,
       fn_formatarCNPJ(r.cnpj) AS cnpj_formatado
FROM   restaurantes r
LIMIT  5;


-- ── 11. Produtos com estoque abaixo do mínimo ────────────────────────────────
SELECT p.nome       AS produto,
       r.nome       AS restaurante,
       e.quantidade AS estoque_atual,
       e.quantidade_minima
FROM   estoque e
JOIN   produtos     p ON p.id = e.produto_id
JOIN   restaurantes r ON r.id = p.restaurante_id
WHERE  e.quantidade < e.quantidade_minima
ORDER  BY e.quantidade ASC;


-- ── 12. Rastreamento completo de todos os pedidos ─────────────────────────────
SELECT p.id AS pedido_id, u.nome AS cliente,
       se.status, se.descricao, se.data_hora
FROM   status_entrega se
JOIN   pedidos  p ON p.id = se.pedido_id
JOIN   usuarios u ON u.id = p.usuario_id
ORDER  BY se.pedido_id, se.data_hora;


-- ── 13. Reclamações abertas por prioridade ────────────────────────────────────
SELECT r.id, u.nome AS cliente, p.id AS pedido_id,
       r.titulo, r.prioridade, r.status, r.data_abertura
FROM   reclamacoes r
JOIN   usuarios u ON u.id = r.usuario_id
LEFT   JOIN pedidos p ON p.id = r.pedido_id
WHERE  r.status IN ('aberta','em_analise')
ORDER  BY FIELD(r.prioridade,'critica','alta','media','baixa'), r.data_abertura;


-- ── 14. Entregadores disponíveis por cidade ───────────────────────────────────
SELECT end2.cidade, end2.estado,
       e.nome AS entregador, e.tipo_veiculo,
       e.avaliacao_media, e.total_entregas
FROM   entregadores e
JOIN   enderecos end2 ON end2.id = e.endereco_id
WHERE  e.disponivel = 1
  AND  e.ativo      = 1
ORDER  BY end2.estado, end2.cidade, e.avaliacao_media DESC;


-- ── 15. Dashboard resumido do sistema ────────────────────────────────────────
SELECT 'Total de Usuários'     AS indicador, COUNT(*) AS valor FROM usuarios  WHERE ativo = 1
UNION ALL
SELECT 'Total de Entregadores', COUNT(*) FROM entregadores WHERE ativo = 1
UNION ALL
SELECT 'Total de Restaurantes', COUNT(*) FROM restaurantes WHERE ativo = 1
UNION ALL
SELECT 'Total de Pedidos',      COUNT(*) FROM pedidos
UNION ALL
SELECT 'Pedidos Entregues',     COUNT(*) FROM pedidos WHERE status = 'entregue'
UNION ALL
SELECT 'Pedidos Cancelados',    COUNT(*) FROM pedidos WHERE status = 'cancelado'
UNION ALL
SELECT 'Reclamações Abertas',   COUNT(*) FROM reclamacoes WHERE status IN ('aberta','em_analise')
UNION ALL
SELECT 'Faturamento Total (R$)', ROUND(SUM(valor_total), 2) FROM pedidos WHERE status = 'entregue';

