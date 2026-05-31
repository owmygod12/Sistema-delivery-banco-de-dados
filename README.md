# Projeto Final — Sistema de Delivery (Estilo iFood)
**Desenvolvimento de Banco de Dados Relacional com MySQL 8.0+**

---

## Sobre o Projeto

Sistema de gerenciamento de delivery que cobre múltiplos restaurantes, clientes e entregadores, implementado integralmente em MySQL 8.0+ com modelagem normalizada (3FN), integridade referencial completa e os objetos de banco de dados exigidos pelo desafio.

---

## Estrutura de Pastas

```
/projeto-final-delivery
│── /docs
│   └── relatorio_tecnico.pdf       ← Relatório técnico (modelagem + justificativas)
│
│── /scripts
│   ├── 01_ddl_schema.sql           ← Criação de tabelas, constraints e índices
│   ├── 02_dml_inserts.sql          ← 20+ inserts por tabela + 5 UPDATEs + 5 DELETEs
│   ├── 03_functions.sql            ← fn_formatarCPF, fn_formatarCNPJ,
│   │                                  fn_validarSenha, fn_encriptarSenha
│   ├── 04_procedures.sql           ← sp_cadastrarCliente, sp_cadastrarEntregador,
│   │                                  sp_cadastrarProduto, sp_cadastrarPedido
│   ├── 05_triggers.sql             ← tg_auditoria_pedido (INSERT/UPDATE/DELETE)
│   │                                  + tg_estoque_alerta_minimo
│   │                                  + tg_status_entrega_sync
│   └── 06_views_queries.sql        ← vw_relatorio_regional + 15 consultas analíticas
│
└── README.md
```

---

## Como Executar

### Pré-requisitos
- MySQL 8.0+ instalado e em execução
- Cliente: MySQL Workbench, DBeaver, TablePlus ou terminal

### Ordem de execução (obrigatória)

```sql
-- Execute nessa ordem exata para evitar erros de dependência
SOURCE scripts/01_ddl_schema.sql;    -- 1º: cria o banco e as tabelas
SOURCE scripts/02_dml_inserts.sql;   -- 2º: carga de dados
SOURCE scripts/03_functions.sql;     -- 3º: functions (usadas pelas procedures)
SOURCE scripts/04_procedures.sql;    -- 4º: stored procedures
SOURCE scripts/05_triggers.sql;      -- 5º: triggers
SOURCE scripts/06_views_queries.sql; -- 6º: view e consultas analíticas
```

> **Dica:** No terminal MySQL, navegue até a pasta raiz do projeto e execute:
> ```bash
> mysql -u root -p < scripts/01_ddl_schema.sql
> mysql -u root -p delivery_db < scripts/02_dml_inserts.sql
> # ... e assim por diante
> ```

---

## Tabelas Criadas (15 tabelas)

| Tabela               | Descrição                                         | RF/RNF     |
|----------------------|---------------------------------------------------|------------|
| `regioes`            | Zonas geográficas de entrega                      | RNF04      |
| `enderecos`          | Endereços compartilhados (clientes/rest./entreg.) | RF01/02/03 |
| `usuarios`           | Clientes cadastrados                              | RF01       |
| `entregadores`       | Parceiros entregadores com dados do veículo       | RF02       |
| `restaurantes`       | Estabelecimentos parceiros e taxas                | RF03       |
| `categorias_produto` | Categorias dos itens do cardápio                  | RF03       |
| `produtos`           | Itens do cardápio com preço                       | RF03       |
| `estoque`            | Controle de quantidade por produto                | RF04       |
| `taxas`              | Tabela de taxas (entrega/serviço/cancelamento)    | RF06       |
| `pedidos`            | Pedidos com valores calculados                    | RF05       |
| `itens_pedido`       | Itens que compõem cada pedido                     | RF05       |
| `status_entrega`     | Rastreamento GPS de cada entrega                  | RF08       |
| `faq`                | Perguntas frequentes do SAC                       | RF07       |
| `reclamacoes`        | Central de reclamações e atendimento              | RF07       |
| `historico_pedidos`  | Tabela de auditoria/espelho de pedidos            | RNF05      |

---

## Objetos de Banco de Dados

### Functions (`03_functions.sql`)

| Function              | Entrada              | Saída                  | Descrição                            |
|-----------------------|----------------------|------------------------|--------------------------------------|
| `fn_formatarCPF`      | `VARCHAR(11)`        | `VARCHAR(14)`          | Formata `12345678901` → `123.456.789-01` |
| `fn_formatarCNPJ`     | `VARCHAR(14)`        | `VARCHAR(18)`          | Formata `12345678000101` → `12.345.678/0001-01` |
| `fn_validarSenha`     | `VARCHAR(255)`       | `TINYINT(1)` (0 ou 1)  | Verifica 8+ chars, maiúsc., minúsc., número e símbolo |
| `fn_encriptarSenha`   | `VARCHAR(255)`       | `VARCHAR(255)`         | `SHA2(salt + senha, 256)` — RNF02    |

### Stored Procedures (`04_procedures.sql`)

| Procedure               | Descrição                                                    |
|-------------------------|--------------------------------------------------------------|
| `sp_cadastrarCliente`   | Valida senha, criptografa, formata CPF, cria endereço e usuário em transação |
| `sp_cadastrarEntregador`| Formata CPF, valida CNH, exige placa para veículos motorizados |
| `sp_cadastrarProduto`   | Valida preço > 0, restaurante/categoria ativos, inicializa estoque |
| `sp_cadastrarPedido`    | Verifica estoque de todos os itens, calcula taxas, insere pedido + itens + decrementa estoque + registra status inicial |

### Triggers (`05_triggers.sql`)

| Trigger                        | Evento               | Ação                                           |
|--------------------------------|----------------------|------------------------------------------------|
| `tg_auditoria_pedido_insert`   | AFTER INSERT pedidos | Grava espelho completo em `historico_pedidos`  |
| `tg_auditoria_pedido_update`   | AFTER UPDATE pedidos | Registra OLD + NEW status no histórico         |
| `tg_auditoria_pedido_delete`   | BEFORE DELETE pedidos| Preserva o registro antes de excluir           |
| `tg_estoque_alerta_minimo`     | AFTER UPDATE estoque | Alerta quando quantidade cai abaixo do mínimo  |
| `tg_status_entrega_sync`       | AFTER UPDATE pedidos | Sincroniza `status_entrega` automaticamente    |

### View (`06_views_queries.sql`)

| View                    | Descrição                                                         |
|-------------------------|-------------------------------------------------------------------|
| `vw_relatorio_regional` | Join completo de pedidos × restaurantes × regiões × itens × categorias. Filtráveis por região, período, tipo de item e valor total. |

---

## Dados de Carga (02_dml_inserts.sql)

| Tabela               | Registros inseridos |
|----------------------|---------------------|
| regioes              | 20                  |
| enderecos            | 60                  |
| usuarios             | 20 + testes         |
| entregadores         | 20 + testes         |
| restaurantes         | 20                  |
| categorias_produto   | 20                  |
| produtos             | 40 (2 por restaurante) |
| estoque              | 40                  |
| taxas                | 20                  |
| pedidos              | 20                  |
| itens_pedido         | 40                  |
| status_entrega       | 25                  |
| faq                  | 20                  |
| reclamacoes          | 20                  |

**Exemplos de UPDATE (5):** status de pedido, disponibilidade de entregador, ajuste de estoque, avaliação de restaurante, resolução de reclamação.

**Exemplos de DELETE (5):** FAQ obsoleto, produto descontinuado, usuário de teste, taxa piloto, endereço inválido.

---

## Segurança (RNF02)

- Senhas nunca armazenadas em texto plano
- Hash `SHA2(salt + senha, 256)` via `fn_encriptarSenha`
- Salt fixo de aplicação: `delivery_salt_2025_`
- Validação de força antes de persistir: `fn_validarSenha`
- Em produção: recomenda-se `bcrypt` ou `Argon2` implementados na camada de aplicação

---

## Vídeo de Demonstração

> **[Inserir link do YouTube aqui]**  
> Duração: até 8 minutos | Visibilidade: Não listado

---

## Repositório Git

> **[Inserir link do GitHub/GitLab aqui]**

---

## Autor

Projeto desenvolvido como entrega final da disciplina de **Banco de Dados**.

---

*MySQL 8.0+ | InnoDB | UTF8MB4 | 3ª Forma Normal*
