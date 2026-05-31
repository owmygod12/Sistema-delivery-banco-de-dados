--  Descrição : Funções auxiliares de formatação, validação e segurança
 
DROP FUNCTION IF EXISTS fn_formatarCPF;
DROP FUNCTION IF EXISTS fn_formatarCNPJ;
DROP FUNCTION IF EXISTS fn_validarSenha;
DROP FUNCTION IF EXISTS fn_encriptarSenha;
 
USE delivery_db;
 
DELIMITER $$
 

CREATE FUNCTION fn_formatarCPF(p_cpf VARCHAR(11))
RETURNS VARCHAR(14)
DETERMINISTIC
COMMENT 'Recebe 11 dígitos e retorna CPF formatado (000.000.000-00)'
BEGIN
  -- Validação: deve conter exatamente 11 dígitos
  IF p_cpf IS NULL OR LENGTH(TRIM(p_cpf)) != 11 THEN
    RETURN NULL;
  END IF;
 
  IF p_cpf REGEXP '[^0-9]' THEN
    RETURN NULL;
  END IF;
 
  RETURN CONCAT(
    SUBSTRING(p_cpf, 1, 3), '.',
    SUBSTRING(p_cpf, 4, 3), '.',
    SUBSTRING(p_cpf, 7, 3), '-',
    SUBSTRING(p_cpf, 10, 2)
  );
END$$
 

CREATE FUNCTION fn_formatarCNPJ(p_cnpj VARCHAR(14))
RETURNS VARCHAR(18)
DETERMINISTIC
COMMENT 'Recebe 14 dígitos e retorna CNPJ formatado (00.000.000/0000-00)'
BEGIN
  -- Validação: deve conter exatamente 14 dígitos
  IF p_cnpj IS NULL OR LENGTH(TRIM(p_cnpj)) != 14 THEN
    RETURN NULL;
  END IF;
 
  IF p_cnpj REGEXP '[^0-9]' THEN
    RETURN NULL;
  END IF;
 
  RETURN CONCAT(
    SUBSTRING(p_cnpj,  1, 2), '.',
    SUBSTRING(p_cnpj,  3, 3), '.',
    SUBSTRING(p_cnpj,  6, 3), '/',
    SUBSTRING(p_cnpj,  9, 4), '-',
    SUBSTRING(p_cnpj, 13, 2)
  );
END$$
 

CREATE FUNCTION fn_validarSenha(p_senha VARCHAR(255))
RETURNS TINYINT(1)
DETERMINISTIC
COMMENT 'Retorna 1 se a senha atende aos critérios de segurança, 0 caso contrário'
BEGIN
  -- Critério 1: comprimento mínimo
  IF LENGTH(p_senha) < 8 THEN
    RETURN 0;
  END IF;
 
  -- Critério 2: ao menos uma letra maiúscula (A-Z)
  IF NOT (p_senha REGEXP '[A-Z]') THEN
    RETURN 0;
  END IF;
 
  -- Critério 3: ao menos uma letra minúscula (a-z)
  IF NOT (p_senha REGEXP '[a-z]') THEN
    RETURN 0;
  END IF;
 
  -- Critério 4: ao menos um dígito numérico
  IF NOT (p_senha REGEXP '[0-9]') THEN
    RETURN 0;
  END IF;
 
  -- Critério 5: ao menos um caractere especial
  IF NOT (p_senha REGEXP '[^a-zA-Z0-9]') THEN
    RETURN 0;
  END IF;
 
  RETURN 1;
END$$
 

CREATE FUNCTION fn_encriptarSenha(p_senha VARCHAR(255))
RETURNS VARCHAR(255)
DETERMINISTIC
COMMENT 'Gera hash SHA-256 com salt de aplicação para armazenamento seguro (RNF02)'
BEGIN
  -- Salt de aplicação: definido aqui e replicado nos clientes que geram o hash
  -- Em produção, recomenda-se bcrypt via aplicação; SHA-256 aqui para fins didáticos
  DECLARE v_salt VARCHAR(50) DEFAULT 'delivery_salt_2025_';
 
  IF p_senha IS NULL OR LENGTH(TRIM(p_senha)) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'fn_encriptarSenha: senha não pode ser nula ou vazia.';
  END IF;
 
  RETURN SHA2(CONCAT(v_salt, p_senha), 256);
END$$
 
DELIMITER ;
 

-- Demonstração--
SELECT fn_formatarCPF('12345678901') AS cpf_formatado;
SELECT fn_validarSenha('senhaforte@1234') AS senha_forte;
SELECT fn_encriptarSenha('Teste@123')  AS hash_gerado;



-- daqui pra cima script --





-- TESTES DAS FUNCTIONS

 
-- Teste fn_formatarCPF
SELECT fn_formatarCPF('12345678901')  AS cpf_formatado;     -- 123.456.789-01
SELECT fn_formatarCPF('123')          AS cpf_invalido;       -- NULL
SELECT fn_formatarCPF('123ABC45678')  AS cpf_com_letras;     -- NULL
 
-- Teste fn_formatarCNPJ
SELECT fn_formatarCNPJ('12345678000101') AS cnpj_formatado;  -- 12.345.678/0001-01
SELECT fn_formatarCNPJ('1234567')        AS cnpj_invalido;    -- NULL
 
-- Teste fn_validarSenha
SELECT fn_validarSenha('Abc@1234')   AS senha_forte;         -- 1
SELECT fn_validarSenha('abc123')     AS sem_maiuscula;        -- 0
SELECT fn_validarSenha('ABC@1234')   AS sem_minuscula;        -- 0
SELECT fn_validarSenha('Abcdefgh')   AS sem_numero;           -- 0
SELECT fn_validarSenha('Abc12345')   AS sem_especial;         -- 0
SELECT fn_validarSenha('Ab@1')       AS muito_curta;          -- 0
 
-- Teste fn_encriptarSenha
SELECT fn_encriptarSenha('Teste@123')  AS hash_gerado;
-- Deve bater com SHA2('delivery_salt_2025_Teste@123', 256)
SELECT SHA2(CONCAT('delivery_salt_2025_', 'Teste@123'), 256) AS hash_direto;
SELECT SHA2(CONCAT('delivery_salt_2025_', 'Teste@123'), 256) AS hash_direto;
 





