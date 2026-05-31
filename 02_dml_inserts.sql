
USE delivery_db;


-- 1. REGIÕES  (20 registros)

INSERT INTO regioes (nome, estado, cidade, codigo_ibge) VALUES
('Centro',          'SP', 'São Paulo',        '3550308'),
('Pinheiros',       'SP', 'São Paulo',        '3550308'),
('Vila Madalena',   'SP', 'São Paulo',        '3550308'),
('Itaim Bibi',      'SP', 'São Paulo',        '3550308'),
('Moema',           'SP', 'São Paulo',        '3550308'),
('Centro',          'RJ', 'Rio de Janeiro',   '3304557'),
('Ipanema',         'RJ', 'Rio de Janeiro',   '3304557'),
('Copacabana',      'RJ', 'Rio de Janeiro',   '3304557'),
('Barra da Tijuca', 'RJ', 'Rio de Janeiro',   '3304557'),
('Botafogo',        'RJ', 'Rio de Janeiro',   '3304557'),
('Savassi',         'MG', 'Belo Horizonte',   '3106200'),
('Lourdes',         'MG', 'Belo Horizonte',   '3106200'),
('Centro',          'MG', 'Belo Horizonte',   '3106200'),
('Batel',           'PR', 'Curitiba',         '4106902'),
('Centro',          'PR', 'Curitiba',         '4106902'),
('Moinhos de Vento','RS', 'Porto Alegre',     '4314902'),
('Centro Histórico','RS', 'Porto Alegre',     '4314902'),
('Boa Viagem',      'PE', 'Recife',           '2611606'),
('Aldeota',         'CE', 'Fortaleza',        '2304400'),
('Pituba',          'BA', 'Salvador',         '2927408');


-- 2. ENDEREÇOS  (60 registros: 1-20 usuários | 21-40 entregadores | 41-60 restaurantes)

INSERT INTO enderecos (logradouro, numero, complemento, bairro, cidade, estado, cep, regiao_id, latitude, longitude) VALUES
-- Endereços de Usuários (1-20)
('Rua Consolação',        '1200', 'Apto 42',  'Centro',          'São Paulo',      'SP', '01301000', 1,  -23.5505, -46.6333),
('Av. Paulista',          '800',  'Sala 10',  'Pinheiros',       'São Paulo',      'SP', '01310100', 2,  -23.5613, -46.6562),
('Rua Fradique Coutinho', '330',  NULL,       'Vila Madalena',   'São Paulo',      'SP', '05416040', 3,  -23.5654, -46.6913),
('Al. Lorena',            '750',  'Cj 51',    'Itaim Bibi',      'São Paulo',      'SP', '01424001', 4,  -23.5870, -46.6678),
('Rua Tomás Gonzaga',     '90',   NULL,       'Moema',           'São Paulo',      'SP', '04520020', 5,  -23.6054, -46.6669),
('Rua da Assembleia',     '10',   'Bl B',     'Centro',          'Rio de Janeiro', 'RJ', '20011001', 6,  -22.9068, -43.1729),
('Rua Visconde de Pirajá','300',  'Cobertura','Ipanema',         'Rio de Janeiro', 'RJ', '22410003', 7,  -22.9842, -43.2005),
('Av. Atlântica',         '2000', 'Apto 15',  'Copacabana',      'Rio de Janeiro', 'RJ', '22070011', 8,  -22.9685, -43.1870),
('Av. das Américas',      '5000', NULL,       'Barra da Tijuca', 'Rio de Janeiro', 'RJ', '22640102', 9,  -23.0012, -43.3650),
('Rua Voluntários da Pátria','110',NULL,      'Botafogo',        'Rio de Janeiro', 'RJ', '22270010', 10, -22.9460, -43.1776),
('Rua Fernandes Tourinho', '200', 'Apto 3',   'Savassi',         'Belo Horizonte', 'MG', '30112000', 11, -19.9391, -43.9291),
('Av. do Contorno',        '500', NULL,       'Lourdes',         'Belo Horizonte', 'MG', '30110015', 12, -19.9250, -43.9310),
('Rua da Bahia',           '150', 'Sala 2',   'Centro',          'Belo Horizonte', 'MG', '30160010', 13, -19.9166, -43.9345),
('Rua Bispo Dom José',     '60',  NULL,       'Batel',           'Curitiba',       'PR', '80240090', 14, -25.4412, -49.2900),
('Rua XV de Novembro',     '722', 'Sl 3',     'Centro',          'Curitiba',       'PR', '80020310', 15, -25.4296, -49.2712),
('Rua Padre Chagas',       '300', 'Apto 11',  'Moinhos de Vento','Porto Alegre',   'RS', '90570080', 16, -30.0330, -51.2094),
('Rua dos Andradas',       '400', NULL,       'Centro Histórico', 'Porto Alegre',  'RS', '90020004', 17, -30.0277, -51.2287),
('Av. Boa Viagem',         '2100','Bl C',     'Boa Viagem',      'Recife',         'PE', '51011000', 18, -8.1199,  -34.9015),
('Av. Santos Dumont',      '3100',NULL,       'Aldeota',         'Fortaleza',      'CE', '60150161', 19, -3.7319,  -38.5267),
('Rua Caetano Moura',      '450', 'Cobertura','Pituba',          'Salvador',       'BA', '41810390', 20, -12.9973, -38.4539),

-- Endereços de Entregadores (21-40)
('Rua Augusta',            '600', NULL,       'Centro',          'São Paulo',      'SP', '01305000', 1,  -23.5547, -46.6487),
('Rua Oscar Freire',       '900', 'Casa 2',   'Pinheiros',       'São Paulo',      'SP', '01426001', 2,  -23.5631, -46.6701),
('Rua Harmonia',           '200', NULL,       'Vila Madalena',   'São Paulo',      'SP', '05435000', 3,  -23.5583, -46.6895),
('Rua Dr. Melo Alves',     '80',  NULL,       'Itaim Bibi',      'São Paulo',      'SP', '01417010', 4,  -23.5820, -46.6577),
('Av. Ibirapuera',         '2000','Ap 61',    'Moema',           'São Paulo',      'SP', '04029000', 5,  -23.5974, -46.6649),
('Rua Sete de Setembro',   '111', NULL,       'Centro',          'Rio de Janeiro', 'RJ', '20050002', 6,  -22.9039, -43.1755),
('Rua Garcia D Ávila',     '54',  NULL,       'Ipanema',         'Rio de Janeiro', 'RJ', '22421120', 7,  -22.9839, -43.1994),
('Rua Santa Clara',        '200', NULL,       'Copacabana',      'Rio de Janeiro', 'RJ', '22041011', 8,  -22.9706, -43.1810),
('Rua Abelardo Bueno',     '1',   'Ap 20',    'Barra da Tijuca', 'Rio de Janeiro', 'RJ', '22775040', 9,  -23.0024, -43.3708),
('Rua Sorocaba',           '150', NULL,       'Botafogo',        'Rio de Janeiro', 'RJ', '22271110', 10, -22.9428, -43.1826),
('Rua Curitiba',           '831', NULL,       'Savassi',         'Belo Horizonte', 'MG', '30170120', 11, -19.9370, -43.9382),
('Av. Álvares Cabral',     '300', NULL,       'Lourdes',         'Belo Horizonte', 'MG', '30170001', 12, -19.9197, -43.9343),
('Rua dos Tupis',          '171', 'Ap 8',     'Centro',          'Belo Horizonte', 'MG', '30190060', 13, -19.9195, -43.9390),
('Av. Sete de Setembro',   '4000','Casa',     'Batel',           'Curitiba',       'PR', '80250100', 14, -25.4437, -49.2826),
('Rua Marechal Floriano',  '200', NULL,       'Centro',          'Curitiba',       'PR', '80010170', 15, -25.4284, -49.2666),
('Av. Goethe',             '20',  NULL,       'Moinhos de Vento','Porto Alegre',   'RS', '90430020', 16, -30.0249, -51.2041),
('Rua General Câmara',     '300', NULL,       'Centro Histórico', 'Porto Alegre',  'RS', '90010230', 17, -30.0265, -51.2219),
('Av. Herculano Bandeira', '500', NULL,       'Boa Viagem',      'Recife',         'PE', '51030020', 18, -8.1159,  -34.9031),
('Rua Major Facundo',      '500', NULL,       'Aldeota',         'Fortaleza',      'CE', '60025110', 19, -3.7299,  -38.5224),
('Av. Tancredo Neves',     '1000','Ap 2',     'Pituba',          'Salvador',       'BA', '41820021', 20, -12.9931, -38.4597),

-- Endereços de Restaurantes (41-60)
('Rua Haddock Lobo',       '150', NULL,       'Centro',          'São Paulo',      'SP', '01414003', 1,  -23.5560, -46.6613),
('Rua Amauri',             '270', NULL,       'Itaim Bibi',      'São Paulo',      'SP', '01448001', 4,  -23.5752, -46.6822),
('Rua Aspicuelta',         '52',  NULL,       'Vila Madalena',   'São Paulo',      'SP', '05433010', 3,  -23.5575, -46.6868),
('Av. Brigadeiro Faria Lima','2000',NULL,     'Pinheiros',       'São Paulo',      'SP', '01452000', 2,  -23.5704, -46.6888),
('Rua Wisard',             '305', NULL,       'Vila Madalena',   'São Paulo',      'SP', '05434080', 3,  -23.5588, -46.6920),
('Av. Nossa Sra. Copacabana','1000',NULL,     'Copacabana',      'Rio de Janeiro', 'RJ', '22060002', 8,  -22.9703, -43.1858),
('Rua Dias Ferreira',      '417', NULL,       'Botafogo',        'Rio de Janeiro', 'RJ', '22431050', 10, -22.9438, -43.1829),
('Rua Prudente de Morais', '630', NULL,       'Ipanema',         'Rio de Janeiro', 'RJ', '22420041', 7,  -22.9828, -43.2000),
('Estrada do Joá',         '1000','Lj 05',   'Barra da Tijuca', 'Rio de Janeiro', 'RJ', '22631001', 9,  -22.9907, -43.3200),
('Rua Gonçalves Dias',     '1500','Loja',     'Centro',          'Rio de Janeiro', 'RJ', '20070050', 6,  -22.9054, -43.1765),
('Av. do Contorno',        '6000','Lj A',     'Savassi',         'Belo Horizonte', 'MG', '30110060', 11, -19.9375, -43.9342),
('Rua Grão Pará',          '1000',NULL,       'Lourdes',         'Belo Horizonte', 'MG', '30150340', 12, -19.9243, -43.9371),
('Av. Raja Gabaglia',      '3000','Loja 2',   'Centro',          'Belo Horizonte', 'MG', '30494170', 13, -19.9480, -43.9773),
('Rua Imaculada Conceição','1430','Sl 101',   'Batel',           'Curitiba',       'PR', '80215182', 14, -25.4425, -49.2861),
('Rua Carlos de Carvalho', '50',  NULL,       'Centro',          'Curitiba',       'PR', '80410180', 15, -25.4307, -49.2699),
('Av. Independência',       '1000',NULL,      'Moinhos de Vento','Porto Alegre',   'RS', '90035075', 16, -30.0368, -51.2119),
('Rua dos Andradas',       '1500',NULL,       'Centro Histórico', 'Porto Alegre',  'RS', '90020012', 17, -30.0301, -51.2273),
('Av. Boa Viagem',         '3000','Lj 2',     'Boa Viagem',      'Recife',         'PE', '51020040', 18, -8.1212,  -34.9021),
('Rua Major Facundo',      '200', NULL,       'Aldeota',         'Fortaleza',      'CE', '60035080', 19, -3.7279,  -38.5202),
('Av. Manoel Dias',        '2000','Loja',     'Pituba',          'Salvador',       'BA', '41810380', 20, -12.9955, -38.4511);


-- 3. USUÁRIOS / CLIENTES  (20 registros – RF01)
--    Senha padrão dos testes: Teste@123  (hash gerado pelo fn_encriptarSenha)

INSERT INTO usuarios (nome, email, senha_hash, cpf, telefone, data_nascimento, endereco_id) VALUES
('Ana Paula Ferreira',     'ana.ferreira@email.com',    SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '12345678901', '11991110001', '1990-03-15', 1),
('Bruno Silva Santos',     'bruno.santos@email.com',    SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '23456789012', '11991110002', '1985-07-22', 2),
('Carla Mendes Lima',      'carla.lima@email.com',      SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '34567890123', '21991110003', '1992-11-05', 3),
('Diego Rocha Alves',      'diego.alves@email.com',     SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '45678901234', '21991110004', '1988-01-30', 4),
('Eduarda Costa Nunes',    'eduarda.nunes@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '56789012345', '31991110005', '1995-06-18', 5),
('Felipe Martins Cardoso', 'felipe.cardoso@email.com',  SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '67890123456', '21991110006', '1983-09-12', 6),
('Gabriela Souza Pinto',   'gabriela.pinto@email.com',  SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '78901234567', '21991110007', '1997-04-25', 7),
('Henrique Oliveira Cruz', 'henrique.cruz@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '89012345678', '21991110008', '1991-12-03', 8),
('Isabella Pereira Gomes', 'isabella.gomes@email.com',  SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '90123456789', '21991110009', '1994-08-17', 9),
('Júlio César Barbosa',    'julio.barbosa@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '01234567890', '21991110010', '1980-02-28', 10),
('Karen Dias Nascimento',  'karen.nascimento@email.com',SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '11223344556', '31991110011', '1993-05-10', 11),
('Leonardo Araújo Mota',   'leonardo.mota@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '22334455667', '31991110012', '1987-10-21', 12),
('Mariana Ribeiro Castro', 'mariana.castro@email.com',  SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '33445566778', '31991110013', '1996-03-07', 13),
('Nicolas Fonseca Duarte', 'nicolas.duarte@email.com',  SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '44556677889', '41991110014', '1990-07-14', 14),
('Olivia Teixeira Moraes', 'olivia.moraes@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '55667788990', '41991110015', '1998-11-29', 15),
('Pedro Lopes Freitas',    'pedro.freitas@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '66778899001', '51991110016', '1982-04-02', 16),
('Quezia Monteiro Brum',   'quezia.brum@email.com',     SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '77889900112', '51991110017', '1999-09-16', 17),
('Rafael Vieira Cunha',    'rafael.cunha@email.com',    SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '88990011223', '81991110018', '1986-06-23', 18),
('Sabrina Xavier Andrade', 'sabrina.andrade@email.com', SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '99001122334', '85991110019', '1991-01-11', 19),
('Thiago Correia Bastos',  'thiago.bastos@email.com',   SHA2(CONCAT('delivery_salt_2025_','Teste@123'),256), '10111213141', '71991110020', '1984-08-08', 20);


-- 4. ENTREGADORES  (20 registros – RF02)

INSERT INTO entregadores (nome, email, senha_hash, cpf, cnh, telefone, tipo_veiculo, placa_veiculo, endereco_id, avaliacao_media, total_entregas) VALUES
('Adam Moreira Faria',       'adam.faria@motoboy.com',     SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '10203040506', 'CNH01234561', '11997770001', 'moto',      'ABC1D23', 21, 4.90, 312),
('Beatriz Lara Campos',      'beatriz.campos@motoboy.com', SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '20304050607', 'CNH01234562', '11997770002', 'bicicleta', NULL,      22, 4.75, 145),
('Carlos Dantas Vidal',      'carlos.vidal@motoboy.com',   SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '30405060708', 'CNH01234563', '21997770003', 'moto',      'DEF2E34', 23, 4.85, 521),
('Diana Sousa Ramos',        'diana.ramos@motoboy.com',    SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '40506070809', 'CNH01234564', '21997770004', 'carro',     'GHI3F45', 24, 4.60, 88),
('Eduardo Neto Borges',      'eduardo.borges@motoboy.com', SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '50607080910', 'CNH01234565', '31997770005', 'moto',      'JKL4G56', 25, 4.95, 734),
('Fernanda Assis Braga',     'fernanda.braga@motoboy.com', SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '60708091011', 'CNH01234566', '21997770006', 'moto',      'MNO5H67', 26, 4.80, 267),
('Gustavo Leão Tavares',     'gustavo.tavares@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '70809101112', 'CNH01234567', '21997770007', 'bicicleta', NULL,      27, 4.70, 193),
('Helena Prado Azevedo',     'helena.azevedo@motoboy.com', SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '80910111213', 'CNH01234568', '21997770008', 'moto',      'PQR6I78', 28, 4.88, 408),
('Igor Macedo Lacerda',      'igor.lacerda@motoboy.com',   SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '91011121314', 'CNH01234569', '21997770009', 'carro',     'STU7J89', 29, 4.50, 62),
('Juliana Couto Salazar',    'juliana.salazar@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '01112131415', 'CNH01234570', '21997770010', 'moto',      'VWX8K90', 30, 4.92, 615),
('Kelvin Pinto Medeiros',    'kelvin.medeiros@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '11213141516', 'CNH01234571', '31997770011', 'moto',      'YZA9L01', 31, 4.77, 356),
('Laura Fontes Queiroz',     'laura.queiroz@motoboy.com',  SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '21314151617', 'CNH01234572', '31997770012', 'bicicleta', NULL,      32, 4.65, 112),
('Marcos Batista Pedroso',   'marcos.pedroso@motoboy.com', SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '31415161718', 'CNH01234573', '31997770013', 'moto',      'BCD0M12', 33, 4.83, 489),
('Natália Guedes Esteves',   'natalia.esteves@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '41516171819', 'CNH01234574', '41997770014', 'moto',      'EFG1N23', 34, 4.71, 221),
('Otávio Rezende Leal',      'otavio.leal@motoboy.com',    SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '51617181920', 'CNH01234575', '41997770015', 'van',       'HIJ2O34', 35, 4.55, 78),
('Patrícia Holanda Sena',    'patricia.sena@motoboy.com',  SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '61718192021', 'CNH01234576', '51997770016', 'moto',      'KLM3P45', 36, 4.89, 567),
('Rodrigo Uchôa Figueiredo', 'rodrigo.figueiredo@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256),'71819202122','CNH01234577','51997770017','moto',      'NOP4Q56', 37, 4.73, 302),
('Simone Maia Carvalho',     'simone.carvalho@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '81920212223', 'CNH01234578', '81997770018', 'moto',      'QRS5R67', 38, 4.80, 415),
('Tiago Belém Cavalcante',   'tiago.cavalcante@motoboy.com',SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256),'92021222324','CNH01234579','85997770019','bicicleta',  NULL,      39, 4.62, 134),
('Ursula Vasconcelos Pires', 'ursula.pires@motoboy.com',   SHA2(CONCAT('delivery_salt_2025_','Rider@456'),256), '02122232425', 'CNH01234580', '71997770020', 'moto',      'TUV6S78', 40, 4.91, 628);


-- 5. RESTAURANTES  (20 registros – RF03)

INSERT INTO restaurantes (nome, cnpj, email, telefone, descricao, categoria, endereco_id, taxa_entrega, tempo_entrega_min, avaliacao_media) VALUES
('Sabor do Chef',          '12345678000101','contato@sabordochef.com',     '1130001001','Alta gastronomia com menu executivo diário.',              'Contemporânea',   41, 5.90, 35, 4.80),
('Burger King SP',         '12345678000202','sp@burgerking.com',           '1130001002','O melhor hambúrguer do pedaço.',                           'Fast-Food',       42, 3.99, 25, 4.50),
('Sushi Zen',              '12345678000303','contato@sushizen.com',        '1130001003','Culinária japonesa tradicional e temaki.',                  'Japonesa',        43, 6.99, 45, 4.90),
('Pizza Artesanal',        '12345678000404','pizza@artesanal.com',         '1130001004','Pizzas napolitanas com forno a lenha.',                    'Pizzaria',        44, 4.99, 40, 4.75),
('Vegano Gourmet',         '12345678000505','saudavel@veganogourmet.com',  '1130001005','Culinária vegana e orgânica, sem glúten.',                 'Vegano',          45, 5.50, 30, 4.60),
('Fogo de Chão RJ',        '12345678000606','rj@fogodechao.com',           '2130001006','Churrascaria premium rodízio completo.',                   'Churrascaria',    46, 7.99, 50, 4.85),
('Cantina Italiana',       '12345678000707','reservas@cantina.com',        '2130001007','Massas artesanais e risotos tradicionais.',                'Italiana',        47, 5.99, 40, 4.70),
('Mar e Terra',            '12345678000808','contato@maraterra.com',       '2130001008','Frutos do mar frescos e pratos da costa carioca.',         'Frutos do Mar',   48, 6.50, 45, 4.65),
('Açaí Lovers',            '12345678000909','oi@acailovers.com',           '2130001009','Açaí na tigela, smoothies e bowls saudáveis.',             'Saudável',        49, 3.50, 20, 4.55),
('Pão na Chapa',           '12345678001010','atendimento@paonacha.com',    '2130001010','Café da manhã e brunch todo o dia.',                       'Café & Brunch',   50, 4.50, 25, 4.40),
('Mineiro Demais',         '12345678001111','mineiro@mineirode.com',       '3130001011','Feijão tropeiro, frango na brasa e pão de queijo.',        'Mineira',         51, 5.00, 35, 4.80),
('Thai Garden',            '12345678001212','reserva@thaigarden.com',      '3130001012','Culinária tailandesa autêntica e curries.',                'Tailandesa',      52, 6.00, 40, 4.72),
('Crepe Mania BH',         '12345678001313','bh@crepemania.com',           '3130001013','Crepes doces e salgados na hora.',                         'Creperia',        53, 4.00, 25, 4.45),
('Steakhouse Premium',     '12345678001414','cwr@steakhouse.com',          '4130001014','Carnes maturadas e cortes especiais.',                     'Steakhouse',      54, 7.50, 50, 4.88),
('Frango no Box',          '12345678001515','cwr@frangonobox.com',         '4130001015','Frango assado inteiro com acompanhamentos.',               'Frangueiro',      55, 3.99, 30, 4.35),
('La Pasta',               '12345678001616','poa@lapasta.com',             '5130001016','Massas frescas e molhos artesanais.',                      'Italiana',        56, 5.50, 35, 4.68),
('Barraca do Sul',         '12345678001717','poa@barradosul.com',          '5130001017','Culinária gaúcha: churrasco e café colonial.',             'Gaúcha',          57, 5.00, 40, 4.76),
('Camarão & Cia',          '12345678001818','rec@camaraecia.com',          '8130001018','Moqueca, tapioca e frutos do mar nordestinos.',            'Nordestina',      58, 6.50, 45, 4.82),
('O Caldeirão',            '12345678001919','for@ocaldeiroe.com',          '8530001019','Caldos, sopas e pratos típicos do Nordeste.',              'Nordestina',      59, 4.50, 30, 4.58),
('Acarajé & Vatapá',       '12345678002020','ssa@acaraje.com',             '7130001020','Comida baiana autêntica: moqueca, acarajé e bobó.',       'Baiana',          60, 5.50, 35, 4.90);


-- 6. CATEGORIAS DE PRODUTO  (20 registros)

INSERT INTO categorias_produto (nome, descricao) VALUES
('Entradas',          'Petiscos, antepastos e aperitivos'),
('Prato Principal',   'Pratos completos de almoço ou jantar'),
('Hambúrgueres',      'Sanduíches e hambúrgueres artesanais'),
('Pizzas',            'Pizzas assadas em forno a lenha ou elétrico'),
('Sushis e Sashimis', 'Rolinhos, cones e fatias de peixe cru'),
('Massas',            'Espaguete, lasanha, rigatone e ravióli'),
('Saladas',           'Saladas frescas e bowls'),
('Sobremesas',        'Doces, bolos e sorvetes'),
('Bebidas',           'Refrigerantes, sucos e cervejas'),
('Grelhados',         'Carnes, peixes e legumes na grelha'),
('Frutos do Mar',     'Camarão, lagosta, polvo e mariscos'),
('Vegano/Vegetariano','Pratos 100% de origem vegetal'),
('Fast-Food',         'Lanches rápidos e combos'),
('Doces e Confeitaria','Brigadeiros, macarons e bolos'),
('Café & Bebidas Quentes','Café, chás e chocolate quente'),
('Sopas e Caldos',    'Caldos nutritivos e sopas cremosas'),
('Crepes',            'Crepes doces e salgados'),
('Açaí e Smoothies',  'Tigelas de açaí e vitaminas'),
('Pratos Regionais',  'Culinária típica de cada região do Brasil'),
('Combos e Promoções','Combos e ofertas especiais da casa');

-- 7. PRODUTOS / CARDÁPIO  (40 registros, 2 por restaurante – RF03)

INSERT INTO produtos (restaurante_id, categoria_id, nome, descricao, preco) VALUES
-- Restaurante 1 – Sabor do Chef
(1,  2,  'Filé ao Molho Madeira',       'Filé mignon grelhado com molho madeira e batatas rústicas', 72.90),
(1,  1,  'Carpaccio de Polvo',           'Fatias de polvo com azeite trufado e rúcula',              45.00),
-- Restaurante 2 – Burger King SP
(2,  3,  'Whopper Duplo',                'Dois hambúrgueres, alface, tomate, cebola e maionese',     39.90),
(2,  9,  'Combo Refrigerante 500ml',     'Refrigerante lata gelado',                                  7.90),
-- Restaurante 3 – Sushi Zen
(3,  5,  'Temaki Salmão Premium',        'Cone de arroz com salmão, cream cheese e gergelim',        32.50),
(3,  5,  'Combinado 20 Peças',           'Mix de sushi e sashimi premium',                           89.90),
-- Restaurante 4 – Pizza Artesanal
(4,  4,  'Pizza Margherita',             'Molho de tomate, mussarela fior di latte e manjericão',    52.00),
(4,  4,  'Pizza Quatrro Formaggi',       'Quatro queijos italianos em massa napolitana',             65.00),
-- Restaurante 5 – Vegano Gourmet
(5,  12, 'Bowl de Quinoa',               'Quinoa, grão-de-bico, abacate e molho tahine',             38.50),
(5,  12, 'Hambúrguer de Lentilha',       'Burger de lentilha com tomate, alface e molho vegano',    34.00),
-- Restaurante 6 – Fogo de Chão RJ
(6,  10, 'Picanha na Brasa',             'Picanha premium grelhada com acompanhamentos',             98.00),
(6,  2,  'Costela no Bafo',              'Costela assada lentamente por 12 horas',                   85.00),
-- Restaurante 7 – Cantina Italiana
(7,  6,  'Pappardelle ao Ragù',          'Massa fresca com molho de ossobuco desfiado',             64.90),
(7,  6,  'Gnocchi di Patate',            'Nhoque de batata com manteiga de trufas',                 58.00),
-- Restaurante 8 – Mar e Terra
(8,  11, 'Moqueca de Camarão',           'Camarão em molho de dendê, coco e coentro',               79.90),
(8,  11, 'Polvo Grelhado',               'Polvo com legumes salteados e azeite de limão',            92.00),
-- Restaurante 9 – Açaí Lovers
(9,  18, 'Açaí 500ml Premium',           'Açaí com granola, banana, morango e mel',                 26.90),
(9,  18, 'Smoothie Verde Detox',          'Espinafre, pepino, maçã verde e gengibre',                22.00),
-- Restaurante 10 – Pão na Chapa
(10, 15, 'Café Colonial Completo',        'Pão, queijo, presunto, bolo, frutas e café da manhã',    48.00),
(10, 15, 'Cappuccino Especial',           'Cappuccino italiano com leite vaporizado e canela',       14.90),
-- Restaurante 11 – Mineiro Demais
(11, 19, 'Feijão Tropeiro Mineiro',       'Feijão tropeiro com couve, bacon, ovo e linguiça',       39.90),
(11, 19, 'Frango Caipira na Brasa',       'Meio frango caipira grelhado com farofa e couve',        44.00),
-- Restaurante 12 – Thai Garden
(12, 2,  'Pad Thai Tradicional',          'Macarrão de arroz com camarão, amendoim e molho',        54.90),
(12, 2,  'Curry Verde com Frango',        'Curry verde tailandês com leite de coco e jasmine',      52.00),
-- Restaurante 13 – Crepe Mania BH
(13, 17, 'Crepe de Frango com Requeijão', 'Crepe salgado recheado com frango e requeijão cremoso', 24.90),
(13, 17, 'Crepe Nutella com Morango',     'Crepe doce com Nutella e morangos frescos',              26.50),
-- Restaurante 14 – Steakhouse Premium
(14, 10, 'T-Bone 500g Maturado',          'T-Bone maturado a seco com manteiga de ervas',          128.00),
(14, 1,  'Tartare de Filé',               'Carne crua temperada com mostarda Dijon e alcaparras',   62.00),
-- Restaurante 15 – Frango no Box
(15, 2,  'Frango Inteiro Assado',         'Frango assado com alho e ervas, farofa e vinagrete',    55.00),
(15, 2,  'Meia Porção de Frango',         'Metade do frango assado com arroz e salada',             32.00),
-- Restaurante 16 – La Pasta
(16, 6,  'Lasanha Bolonhesa',             'Camadas de massa fresca com ragù e béchamel',            48.90),
(16, 6,  'Fettuccine Alfredo',            'Fettuccine com molho cremoso de parmesão e manteiga',   44.00),
-- Restaurante 17 – Barraca do Sul
(17, 19, 'Churrasco Gaúcho Misto',        'Mix de costela, linguiça e frango com chimichurri',     78.00),
(17, 19, 'Café Colonial Gaúcho',          'Frios, geleias, pão caseiro, queijo colonial e erva-mate',58.00),
-- Restaurante 18 – Camarão & Cia
(18, 11, 'Moqueca de Peixe Nordestina',   'Peixe em caldo de coco e dendê com pirão',              72.00),
(18, 11, 'Tapioca de Camarão',            'Tapioca com recheio de camarão e catupiry',              34.90),
-- Restaurante 19 – O Caldeirão
(19, 16, 'Caldo de Mocotó',               'Caldo nutritivo de mocotó com pão e vinagrete',          28.90),
(19, 16, 'Sopa de Feijão com Charque',    'Sopa cremosa com feijão e carne-de-sol desfiada',        32.00),
-- Restaurante 20 – Acarajé & Vatapá
(20, 19, 'Acarajé Completo',              'Acarajé com vatapá, camarão seco e pimenta',             28.00),
(20, 19, 'Moqueca Baiana de Camarão',     'Moqueca tradicional baiana com dendê e coentro',        85.00);


-- 8. ESTOQUE  (40 registros – RF04)

INSERT INTO estoque (produto_id, quantidade, quantidade_minima) VALUES
(1,  50,  5), (2,  30,  3), (3,  200, 10), (4,  500, 20),
(5,  80,  8), (6,  60,  6), (7,  70,  5),  (8,  70,  5),
(9,  40,  4), (10, 45,  5), (11, 25,  3),  (12, 20,  2),
(13, 35,  4), (14, 40,  4), (15, 30,  3),  (16, 20,  2),
(17, 150, 15),(18, 100, 10),(19, 40,  4),   (20, 500, 30),
(21, 60,  6), (22, 55,  5), (23, 45,  4),  (24, 40,  4),
(25, 120, 10),(26, 100, 10),(27, 30,  3),   (28, 25,  2),
(29, 90,  8), (30, 100, 10),(31, 55,  5),   (32, 60,  5),
(33, 35,  3), (34, 30,  3), (35, 40,  4),  (36, 50,  5),
(37, 45,  4), (38, 80,  8), (39, 120, 10), (40, 35,  3);


-- 9. TAXAS  (20 registros – RF06)

INSERT INTO taxas (nome, tipo, valor, percentual, descricao) VALUES
('Taxa de Entrega Padrão',         'entrega',      5.90, 0.00, 'Taxa fixa cobrada por entrega padrão'),
('Taxa de Entrega Expressa',       'entrega',      9.90, 0.00, 'Entrega prioritária em até 20 minutos'),
('Taxa de Entrega Longa Distância','entrega',     12.90, 0.00, 'Para rotas acima de 10 km'),
('Taxa de Entrega Moto',           'entrega',      4.90, 0.00, 'Entrega via motocicleta'),
('Taxa de Entrega Bicicleta',      'entrega',      2.50, 0.00, 'Entrega sustentável por bicicleta'),
('Taxa de Serviço Base',           'servico',      2.00, 0.00, 'Taxa fixa de operação da plataforma'),
('Taxa de Serviço Percentual',     'servico',      0.00, 5.00, 'Percentual sobre valor do pedido'),
('Taxa de Serviço Premium',        'servico',      5.00, 0.00, 'Assinantes premium têm desconto'),
('Taxa de Serviço Noturno',        'servico',      3.00, 0.00, 'Aplicada após as 23h'),
('Taxa de Serviço Final de Semana','servico',      3.50, 0.00, 'Cobrada aos sábados e domingos'),
('Cancelamento até 2 min',         'cancelamento', 0.00, 0.00, 'Cancelamento gratuito em até 2 min'),
('Cancelamento após confirmação',  'cancelamento',10.00, 0.00, 'Cobrada após confirmação do restaurante'),
('Cancelamento em preparo',        'cancelamento',15.00, 0.00, 'Pedido já em preparação'),
('Cancelamento em rota',           'cancelamento',20.00, 0.00, 'Entregador já a caminho'),
('Cancelamento recorrente',        'cancelamento',25.00, 0.00, 'Usuário com histórico de cancelamentos'),
('Taxa de Entrega Chuva',          'entrega',      8.00, 0.00, 'Cobrança adicional em dias de chuva'),
('Taxa de Entrega Feriado',        'entrega',     11.00, 0.00, 'Cobrada em feriados nacionais'),
('Taxa de Serviço Evento',         'servico',      4.00, 0.00, 'Aplicada em datas comemorativas'),
('Taxa de Entrega Van',            'entrega',     15.00, 0.00, 'Para pedidos grandes entregues de van'),
('Taxa de Cancelamento Parcial',   'cancelamento', 5.00, 0.00, 'Retirada de item após confirmação');


-- 10. PEDIDOS  (20 registros – RF05)

INSERT INTO pedidos (usuario_id, restaurante_id, entregador_id, endereco_entrega_id, status, valor_subtotal, taxa_entrega, taxa_servico, taxa_cancelamento, valor_total, forma_pagamento, data_pedido, data_confirmacao, data_entrega) VALUES
(1,  1,  1,  1,  'entregue',   118.90, 5.90, 2.00, 0.00, 126.80, 'pix',            '2025-05-01 12:00:00', '2025-05-01 12:03:00', '2025-05-01 12:42:00'),
(2,  2,  2,  2,  'entregue',    47.80, 3.99, 2.00, 0.00,  53.79, 'cartao_credito', '2025-05-01 13:00:00', '2025-05-01 13:02:00', '2025-05-01 13:28:00'),
(3,  3,  3,  3,  'entregue',   122.40, 6.99, 2.00, 0.00, 131.39, 'pix',            '2025-05-02 19:00:00', '2025-05-02 19:04:00', '2025-05-02 19:52:00'),
(4,  4,  4,  4,  'entregue',    52.00, 4.99, 2.00, 0.00,  58.99, 'cartao_debito',  '2025-05-02 20:00:00', '2025-05-02 20:05:00', '2025-05-02 20:48:00'),
(5,  5,  5,  5,  'entregue',    72.50, 5.50, 2.00, 0.00,  80.00, 'pix',            '2025-05-03 12:30:00', '2025-05-03 12:33:00', '2025-05-03 13:05:00'),
(6,  6,  6,  6,  'entregue',   183.00, 7.99, 2.00, 0.00, 192.99, 'pix',            '2025-05-03 20:00:00', '2025-05-03 20:02:00', '2025-05-03 20:55:00'),
(7,  7,  7,  7,  'em_rota',     64.90, 5.99, 2.00, 0.00,  72.89, 'cartao_credito', '2025-05-10 19:00:00', '2025-05-10 19:05:00', NULL),
(8,  8,  8,  8,  'preparando',  79.90, 6.50, 2.00, 0.00,  88.40, 'dinheiro',       '2025-05-10 20:00:00', '2025-05-10 20:03:00', NULL),
(9,  9,  9,  9,  'confirmado',  48.90, 3.50, 2.00, 0.00,  54.40, 'pix',            '2025-05-10 09:00:00', '2025-05-10 09:02:00', NULL),
(10, 10, 10, 10, 'pendente',    62.90, 4.50, 2.00, 0.00,  69.40, 'pix',            '2025-05-10 10:00:00', NULL,                  NULL),
(11, 11, 11, 11, 'entregue',    83.90, 5.00, 2.00, 0.00,  90.90, 'vale_refeicao',  '2025-05-04 12:00:00', '2025-05-04 12:04:00', '2025-05-04 12:40:00'),
(12, 12, 12, 12, 'entregue',   106.90, 6.00, 2.00, 0.00, 114.90, 'pix',            '2025-05-04 19:30:00', '2025-05-04 19:33:00', '2025-05-04 20:15:00'),
(13, 13, 13, 13, 'entregue',    51.40, 4.00, 2.00, 0.00,  57.40, 'cartao_credito', '2025-05-05 18:00:00', '2025-05-05 18:03:00', '2025-05-05 18:32:00'),
(14, 14, 14, 14, 'entregue',   190.00, 7.50, 2.00, 0.00, 199.50, 'cartao_credito', '2025-05-05 20:00:00', '2025-05-05 20:03:00', '2025-05-05 20:55:00'),
(15, 15, 15, 15, 'cancelado',   55.00, 3.99, 2.00,10.00,  70.99, 'pix',            '2025-05-06 12:00:00', '2025-05-06 12:04:00', NULL),
(16, 16, 16, 16, 'entregue',    92.90, 5.50, 2.00, 0.00, 100.40, 'pix',            '2025-05-06 19:00:00', '2025-05-06 19:02:00', '2025-05-06 19:40:00'),
(17, 17, 17, 17, 'entregue',   136.00, 5.00, 2.00, 0.00, 143.00, 'cartao_credito', '2025-05-07 20:00:00', '2025-05-07 20:04:00', '2025-05-07 20:48:00'),
(18, 18, 18, 18, 'entregue',   106.90, 6.50, 2.00, 0.00, 115.40, 'pix',            '2025-05-07 12:00:00', '2025-05-07 12:03:00', '2025-05-07 12:52:00'),
(19, 19, 19, 19, 'pronto',      60.90, 4.50, 2.00, 0.00,  67.40, 'dinheiro',       '2025-05-10 12:00:00', '2025-05-10 12:05:00', NULL),
(20, 20, 20, 20, 'entregue',   113.00, 5.50, 2.00, 0.00, 120.50, 'pix',            '2025-05-08 19:00:00', '2025-05-08 19:02:00', '2025-05-08 19:40:00');


-- 11. ITENS DO PEDIDO  (40 registros – RF05)

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario, subtotal) VALUES
(1,  1,  1, 72.90, 72.90), (1,  2,  1, 45.00, 45.00),
(2,  3,  1, 39.90, 39.90), (2,  4,  1,  7.90,  7.90),
(3,  5,  2, 32.50, 65.00), (3,  6,  1, 57.40, 57.40),
(4,  7,  1, 52.00, 52.00), (4,  4,  1,  7.90,  7.90),
(5,  9,  1, 38.50, 38.50), (5, 10,  1, 34.00, 34.00),
(6, 11,  1, 98.00, 98.00), (6, 12,  1, 85.00, 85.00),
(7, 13,  1, 64.90, 64.90), (7,  4,  1,  7.90,  7.90),
(8, 15,  1, 79.90, 79.90), (8,  4,  1,  7.90,  7.90),
(9, 17,  1, 26.90, 26.90), (9, 18,  1, 22.00, 22.00),
(10,19,  1, 48.00, 48.00), (10,20,  1, 14.90, 14.90),
(11,21,  1, 39.90, 39.90), (11,22,  1, 44.00, 44.00),
(12,23,  1, 54.90, 54.90), (12,24,  1, 52.00, 52.00),
(13,25,  1, 24.90, 24.90), (13,26,  1, 26.50, 26.50),
(14,27,  1,128.00,128.00), (14,28,  1, 62.00, 62.00),
(15,29,  1, 55.00, 55.00), (15, 4,  1,  7.90,  7.90),
(16,31,  1, 48.90, 48.90), (16,32,  1, 44.00, 44.00),
(17,33,  1, 78.00, 78.00), (17,34,  1, 58.00, 58.00),
(18,35,  1, 72.00, 72.00), (18,36,  1, 34.90, 34.90),
(19,37,  1, 28.90, 28.90), (19,38,  1, 32.00, 32.00),
(20,39,  2, 28.00, 56.00), (20,40,  1, 85.00, 85.00);


-- 12. STATUS DE ENTREGA  (25 registros – RF08)

INSERT INTO status_entrega (pedido_id, status, descricao, latitude, longitude, data_hora) VALUES
(1,  'pendente',   'Pedido recebido, aguardando confirmação.',          -23.5505, -46.6333, '2025-05-01 12:00:00'),
(1,  'confirmado', 'Restaurante confirmou o pedido.',                   -23.5560, -46.6613, '2025-05-01 12:03:00'),
(1,  'preparando', 'Pedido em preparação na cozinha.',                  -23.5560, -46.6613, '2025-05-01 12:10:00'),
(1,  'coletado',   'Entregador coletou o pedido.',                      -23.5547, -46.6487, '2025-05-01 12:25:00'),
(1,  'em_rota',    'Entregador a caminho.',                             -23.5510, -46.6400, '2025-05-01 12:33:00'),
(1,  'entregue',   'Pedido entregue com sucesso.',                      -23.5505, -46.6333, '2025-05-01 12:42:00'),
(2,  'pendente',   'Pedido recebido, aguardando confirmação.',          -23.5613, -46.6562, '2025-05-01 13:00:00'),
(2,  'confirmado', 'Restaurante confirmou o pedido.',                   -23.5704, -46.6888, '2025-05-01 13:02:00'),
(2,  'entregue',   'Pedido entregue com sucesso.',                      -23.5613, -46.6562, '2025-05-01 13:28:00'),
(7,  'pendente',   'Pedido recebido, aguardando confirmação.',          -22.9842, -43.2005, '2025-05-10 19:00:00'),
(7,  'confirmado', 'Restaurante confirmou o pedido.',                   -22.9438, -43.1829, '2025-05-10 19:05:00'),
(7,  'preparando', 'Pedido em preparação na cozinha.',                  -22.9438, -43.1829, '2025-05-10 19:15:00'),
(7,  'em_rota',    'Entregador a caminho.',                             -22.9630, -43.1900, '2025-05-10 19:35:00'),
(8,  'pendente',   'Pedido recebido, aguardando confirmação.',          -22.9685, -43.1870, '2025-05-10 20:00:00'),
(8,  'confirmado', 'Restaurante confirmou o pedido.',                   -22.9907, -43.3200, '2025-05-10 20:03:00'),
(8,  'preparando', 'Pedido em preparação na cozinha.',                  -22.9907, -43.3200, '2025-05-10 20:12:00'),
(9,  'pendente',   'Pedido recebido, aguardando confirmação.',          -23.0012, -43.3650, '2025-05-10 09:00:00'),
(9,  'confirmado', 'Restaurante confirmou o pedido.',                   -22.9907, -43.3200, '2025-05-10 09:02:00'),
(10, 'pendente',   'Pedido recebido, aguardando confirmação.',          -22.9460, -43.1776, '2025-05-10 10:00:00'),
(15, 'pendente',   'Pedido recebido, aguardando confirmação.',          -25.4412, -49.2900, '2025-05-06 12:00:00'),
(15, 'confirmado', 'Restaurante confirmou o pedido.',                   -25.4307, -49.2699, '2025-05-06 12:04:00'),
(15, 'cancelado',  'Pedido cancelado pelo cliente.',                    -25.4412, -49.2900, '2025-05-06 12:10:00'),
(19, 'pendente',   'Pedido recebido, aguardando confirmação.',          -3.7319,  -38.5267, '2025-05-10 12:00:00'),
(19, 'confirmado', 'Restaurante confirmou o pedido.',                   -3.7279,  -38.5202, '2025-05-10 12:05:00'),
(19, 'pronto',     'Pedido pronto, aguardando entregador.',             -3.7279,  -38.5202, '2025-05-10 12:30:00');


-- 13. FAQ  (20 registros – RF07)

INSERT INTO faq (pergunta, resposta, categoria, visualizacoes) VALUES
('Como faço um pedido?',                     'Abra o app, escolha o restaurante, selecione os itens e finalize o pagamento.',               'Pedidos',      1240),
('Posso cancelar meu pedido?',               'Sim, em até 2 minutos após o pedido sem custo. Após esse prazo, aplica-se taxa de cancelamento.','Cancelamento', 980),
('Quais formas de pagamento são aceitas?',   'Aceitamos Pix, cartão de crédito, cartão de débito, dinheiro e vale-refeição.',              'Pagamento',    1520),
('Como acompanho meu pedido?',               'Após confirmado, acesse "Meus Pedidos" e clique em "Rastrear" para ver o status em tempo real.','Rastreamento', 870),
('O que fazer se o pedido não chegar?',      'Entre em contato pelo SAC no app. Abriremos uma reclamação e ressarciremos se necessário.',   'SAC',          650),
('Posso pedir para mais de um endereço?',    'Cada pedido é entregue em um endereço. Você pode salvar múltiplos endereços no seu perfil.', 'Endereço',     430),
('Como altero meu endereço de entrega?',     'Vá em Perfil > Endereços e edite ou adicione um novo endereço de entrega.',                  'Endereço',     390),
('Posso reabrir um pedido cancelado?',       'Pedidos cancelados não podem ser reabertos. Realize um novo pedido.',                        'Cancelamento', 320),
('Como avalio um restaurante?',              'Após a entrega, você receberá uma notificação para avaliar o restaurante e o entregador.',    'Avaliação',    780),
('Por que meu pedido foi recusado?',         'Pode ocorrer por indisponibilidade de itens, horário de funcionamento ou área fora do raio.','Pedidos',      560),
('Como funciona a taxa de entrega?',         'A taxa é calculada com base na distância entre o restaurante e o seu endereço de entrega.',  'Pagamento',    1100),
('É seguro salvar meu cartão?',              'Sim. Utilizamos criptografia ponta a ponta e não armazenamos dados sensíveis do cartão.',    'Segurança',    490),
('Como faço para ser um entregador?',        'Acesse cadastro.delivery.com, preencha os dados e envie seus documentos para avaliação.',    'Entregadores', 880),
('O restaurante pode recusar meu pedido?',   'Sim, por lotação, falta de ingredientes ou encerramento antecipado. Não há cobrança.',      'Pedidos',      410),
('Como funciona o programa de fidelidade?',  'A cada R$100 em pedidos, você acumula pontos trocáveis por descontos e brindes.',           'Fidelidade',   670),
('Posso adicionar observações ao pedido?',   'Sim, no campo "Observações" de cada item você pode especificar preferências.',              'Pedidos',      540),
('O que significa cada status de pedido?',   'Pendente>Confirmado>Preparando>Pronto>Coletado>Em Rota>Entregue são as etapas do pedido.', 'Rastreamento', 930),
('Como contato o entregador?',               'No rastreamento do pedido há um botão de chamada/chat direto com o entregador.',            'Rastreamento', 360),
('Posso agendar um pedido?',                 'Sim, selecione "Agendar" no checkout e escolha a data e hora desejadas.',                   'Pedidos',      440),
('Como redefinir minha senha?',              'Na tela de login, clique em "Esqueci minha senha" e siga as instruções por e-mail.',        'Segurança',    720);


-- 14. RECLAMAÇÕES / SAC  (20 registros – RF07)

INSERT INTO reclamacoes (usuario_id, pedido_id, titulo, descricao, status, resposta, prioridade, data_abertura, data_resolucao) VALUES
(1,  1,  'Pedido chegou frio',             'A comida chegou completamente fria.',                       'resolvida', 'Pedimos desculpas e creditamos R$20 de voucher.',    'media',   '2025-05-01 13:00:00', '2025-05-01 15:00:00'),
(2,  2,  'Item faltando',                  'O refrigerante não veio no pedido.',                        'resolvida', 'Reembolsado o valor do item.',                       'media',   '2025-05-01 14:00:00', '2025-05-01 16:00:00'),
(3,  3,  'Sushi com odor estranho',        'O sashimi veio com cheiro suspeito.',                       'resolvida', 'Pedido totalmente reembolsado e alerta ao restaurante.','critica','2025-05-02 21:00:00', '2025-05-03 09:00:00'),
(4,  4,  'Pizza errada entregue',          'Recebi uma pizza diferente da que pedi.',                   'resolvida', 'Nova pizza enviada sem custo.',                      'alta',    '2025-05-02 21:30:00', '2025-05-02 23:00:00'),
(5,  5,  'Atraso na entrega',              'A entrega demorou 1 hora acima do previsto.',               'resolvida', 'Voucher de R$15 concedido.',                         'baixa',   '2025-05-03 14:00:00', '2025-05-03 16:00:00'),
(6,  6,  'Carne mal passada',              'Pedi ao ponto e recebi malpassada.',                        'resolvida', 'Crédito de R$30 e notificação ao restaurante.',      'media',   '2025-05-03 22:00:00', '2025-05-04 08:00:00'),
(7,  7,  'Entregador mal-educado',         'O entregador foi grosseiro no momento da entrega.',         'em_analise','Caso encaminhado para avaliação de conduta.',        'alta',    '2025-05-10 20:00:00', NULL),
(8,  8,  'Pedido cancelado sem motivo',    'O restaurante cancelou sem explicação.',                    'em_analise','Verificando junto ao restaurante.',                  'alta',    '2025-05-10 21:00:00', NULL),
(9,  9,  'Açaí com ingredientes errados',  'Veio com granola mas eu sou alérgico.',                     'aberta',    NULL,                                                 'critica', '2025-05-10 10:00:00', NULL),
(10, 10, 'Demora no atendimento',          'Mais de 15 minutos sem confirmação do pedido.',             'aberta',    NULL,                                                 'baixa',   '2025-05-10 10:30:00', NULL),
(11, 11, 'Porção menor que o esperado',    'A porção de frango estava bem menor que a foto.',           'resolvida', 'Voucher de R$10 creditado.',                         'baixa',   '2025-05-04 13:30:00', '2025-05-04 17:00:00'),
(12, 12, 'Comida derramada na embalagem',  'A embalagem veio aberta e o curry estava derramado.',       'resolvida', 'Reembolso total concedido.',                         'alta',    '2025-05-04 21:00:00', '2025-05-05 08:00:00'),
(13, 13, 'Crepe frio e murcho',            'O crepe chegou frio e sem crocância.',                      'resolvida', 'Voucher de R$10 e feedback ao restaurante.',         'media',   '2025-05-05 19:00:00', '2025-05-05 21:00:00'),
(14, 14, 'T-Bone com osso partido',        'O osso estava partido de forma que poderia machucar.',     'resolvida', 'Reembolso integral e auditoria na cozinha.',         'critica', '2025-05-05 22:00:00', '2025-05-06 09:00:00'),
(15, 15, 'Cobrado taxa de cancelamento injusta','Cancelei dentro do prazo mas fui cobrado.',            'resolvida', 'Taxa estornada após verificação.',                   'alta',    '2025-05-06 13:00:00', '2025-05-06 15:00:00'),
(16, 16, 'Lasanha crua no meio',           'A lasanha estava crua nas camadas internas.',               'resolvida', 'Reembolso do item e alerta ao restaurante.',         'alta',    '2025-05-06 21:00:00', '2025-05-07 08:00:00'),
(17, 17, 'Churrasco sem tempero',          'A carne estava sem tempero algum.',                         'resolvida', 'Voucher de R$20 concedido.',                         'media',   '2025-05-07 22:00:00', '2025-05-08 09:00:00'),
(18, 18, 'Camarão com casca',              'Os camarões vieram com casca, dificultando o consumo.',    'resolvida', 'Voucher de R$15 e nota ao restaurante.',             'media',   '2025-05-07 14:00:00', '2025-05-07 17:00:00'),
(19, 19, 'Pedido trocado',                 'Recebi o pedido de outro cliente.',                         'em_analise','Investigando ocorrência com o entregador.',          'critica', '2025-05-10 13:30:00', NULL),
(20, 20, 'Acarajé sem pimenta',            'Solicitei com pimenta e veio sem.',                         'encerrada', 'Informação registrada para o restaurante.',           'baixa',   '2025-05-08 21:00:00', '2025-05-09 08:00:00');


-- Demonstração --
SELECT COUNT(*) AS total_usuarios FROM usuarios;
SELECT COUNT(*) AS total_pedidos FROM pedidos;
SELECT COUNT(*) AS total_restaurantes FROM restaurantes;

-- daqui pra cima script--













-- EXEMPLOS DE UPDATE (5 operações exemplares)


-- UPDATE 1: Atualizar status de pedido para 'entregue' e registrar data de entrega
UPDATE pedidos
SET    status       = 'entregue',
       data_entrega = CURRENT_TIMESTAMP
WHERE  id = 7;

-- UPDATE 2: Marcar entregador como indisponível (em rota)
UPDATE entregadores
SET    disponivel = 0
WHERE  id = 10;

-- UPDATE 3: Ajustar estoque após devolução de produto
UPDATE estoque
SET    quantidade = quantidade + 5
WHERE  produto_id = 15;

-- UPDATE 4: Atualizar avaliação média de restaurante
UPDATE restaurantes
SET    avaliacao_media = (
  SELECT ROUND(AVG(nota), 2)
  FROM (
    SELECT 4.9 AS nota UNION ALL SELECT 4.8 UNION ALL SELECT 4.7
  ) notas
)
WHERE id = 1;

-- UPDATE 5: Resolver reclamação aberta
UPDATE reclamacoes
SET    status         = 'resolvida',
       resposta       = 'Após investigação, reembolso aprovado em até 3 dias úteis.',
       data_resolucao = CURRENT_TIMESTAMP
WHERE  id = 9;




-- EXEMPLOS DE DELETE (5 operações exemplares)


-- DELETE 1: Remover FAQ desatualizado (substituído por novo conteúdo)
DELETE FROM faq
WHERE  id = 8;

-- DELETE 2: Desativar produto descontinuado (soft delete via update preferível,
--           mas demonstrando hard delete sobre registro de teste)
-- Inserir produto temporário para demonstração do DELETE
INSERT INTO produtos (restaurante_id, categoria_id, nome, descricao, preco)
VALUES (1, 8, 'Sobremesa Teste DELETE', 'Inserido apenas para demonstração', 10.00);

DELETE FROM produtos
WHERE  nome = 'Sobremesa Teste DELETE';

-- DELETE 3: Remover usuário de teste criado acidentalmente
INSERT INTO usuarios (nome, email, senha_hash, cpf, telefone)
VALUES ('Usuário Teste DELETE', 'teste.delete@email.com',
        SHA2(CONCAT('delivery_salt_2025_', 'Teste@123'), 256), '99988877766', '11999999999');

DELETE FROM usuarios
WHERE  email = 'teste.delete@email.com';

-- DELETE 4: Remover taxa inativa que não é mais utilizada
INSERT INTO taxas (nome, tipo, valor, descricao, ativo)
VALUES ('Taxa Piloto Descontinuada', 'servico', 1.00, 'Taxa de teste removida', 0);

DELETE FROM taxas
WHERE  nome = 'Taxa Piloto Descontinuada';

-- DELETE 5: Remover endereço duplicado/inválido inserido por engano
INSERT INTO enderecos (logradouro, numero, bairro, cidade, estado, cep)
VALUES ('Rua Inexistente DELETE', '0', 'Bairro Teste', 'Cidade Teste', 'SP', '00000000');

DELETE FROM enderecos
WHERE  logradouro = 'Rua Inexistente DELETE';




