CREATE TABLE funcionarios (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    cargo TEXT NOT NULL,
    salario REAL NOT NULL,
    data_admissao DATE NOT NULL
);

CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    telefone TEXT,
    email TEXT,
    data_cadastro DATE NOT NULL
);


CREATE TABLE produtos (
    id INTEGER PRIMARY KEY ,
    nome TEXT NOT NULL,
    preco REAL NOT NULL,
    categoria TEXT NOT NULL
);

CREATE TABLE info_produtos (
    id INTEGER PRIMARY KEY auto_increment,
    produto_id INTEGER NOT NULL,
    descricao TEXT,
    ingredientes TEXT,
    FOREIGN KEY (produto_id) REFERENCES produtos (id)
);

CREATE TABLE pedidos (
    ipedido_id INT,
    cliente_id INT,
    produto_id INT,
    quantidade INT,
    data_pedido DATE,
    status VARCHAR(50)
);

CREATE DATABASE IF NOT EXISTS funcionarios;
use clientes;
use produtos;
use info_produtos;
use pedidos;

INSERT INTO funcionarios (nome, cargo, salario, data_admissao) VALUES
('LÃ­via Castro', '222.333.444-55', '1989-11-25', 'Av. RebouÃ§as 1234, SÃ£o Paulo', '11987653421', 'livia.castro@email.com', 'Subgerente', 5500.00, '2019-06-20'),

('Marcos Lima', '333.444.555-66', '1985-04-17', 'Rua Augusta 2020, SÃ£o Paulo', '11987655678', 'marcos.lima@email.com', 'Barman', 2800.00, '2020-01-10'),

('Carla Mendes', '444.555.666-77', '1993-07-03', 'Av. Paulista 1853, SÃ£o Paulo', '11987659876', 'carla.mendes@email.com', 'Atendente', 2600.00, '2020-07-15'),

('Tiago Nunes', '555.666.777-88', '1978-08-12', 'Rua Funchal 500, SÃ£o Paulo', '11987656789', 'tiago.nunes@email.com', 'Sommelier', 3400.00, '2021-04-22'),

('ClÃ¡udia Vieira', '666.777.888-99', '1981-01-19', 'Alameda Lorena 1300, SÃ£o Paulo', '11987657890', 'claudia.vieira@email.com', 'Cozinheira', 3200.00, '2021-08-30'),

('Pedro Martins', '777.888.999-00', '1983-12-05', 'Rua dos Pinheiros 800, SÃ£o Paulo', '11987658901', 'pedro.martins@email.com', 'GarÃ§om', 2700.00, '2022-03-15'),

('Fernanda Rocha', '888.999.000-11', '1990-09-27', 'Av. Faria Lima 1500, SÃ£o Paulo', '11987659012', 'fernanda.rocha@email.com', 'GarÃ§onete', 2700.00, '2022-05-20'),

('AndrÃ© Costa', '999.000.111-22', '1986-03-14', 'Rua Bela Cintra 985, SÃ£o Paulo', '11987660123', 'andre.costa@email.com', 'Gerente', 4700.00, '2022-10-10'),

('Sofia Alves', '000.111.222-33', '1995-06-01', 'Rua ConsolaÃ§Ã£o 1235, SÃ£o Paulo', '11987661234', 'sofia.alves@email.com', 'Recepcionista', 2400.00, '2023-01-01');

INSERT INTO clientes (nome, telefone, email, data_cadastro) VALUES
('Ana Paula', '234.567.890-12', '1985-03-22', 'Rua Oscar Freire, 1290, SÃ£o Paulo', '11987652345', 'ana.paula@email.com', '2023-01-12'),

('Rafael Costa', '345.678.901-23', '1992-07-18', 'Av. Paulista, 1844, SÃ£o Paulo', '11987653456', 'rafael.costa@email.com', '2023-01-12'),

('Camila Rodrigues', '456.789.012-34', '1988-05-24', 'Rua Augusta, 2530, SÃ£o Paulo', '11987654567', 'camila.rodrigues@email.com', '2023-01-12'),

('Eduardo Santos', '567.890.123-45', '1975-11-30', 'Alameda Santos, 980, SÃ£o Paulo', '11987655678', 'eduardo.santos@email.com', '2023-01-12'),

('Fernanda Lima', '678.901.234-56', '1994-04-15', 'Rua da ConsolaÃ§Ã£o, 2000, SÃ£o Paulo', '11987656789', 'fernanda.lima@email.com', '2023-01-12'),

('Gustavo Pereira', '789.012.345-67', '1982-02-28', 'Av. RebouÃ§as, 3001, SÃ£o Paulo', '11987657890', 'gustavo.pereira@email.com', '2023-01-12'),

('Juliana Machado', '890.123.456-78', '1996-09-14', 'Av. Brasil, 1620, SÃ£o Paulo', '11987658901', 'juliana.machado@email.com', '2023-01-12'),

('Marcos Ribeiro', '901.234.567-89', '1991-12-12', 'Rua Bela Cintra, 1225, SÃ£o Paulo', '11987659012', 'marcos.ribeiro@email.com', '2023-01-12'),

('Patricia Almeida', '912.345.678-90', '1987-06-19', 'Rua Haddock Lobo, 1327, SÃ£o Paulo', '11987660123', 'patricia.almeida@email.com', '2023-01-12'),

('Roberto Nunes', '923.456.789-01', '1979-03-21', 'Av. Nove de Julho, 2045, SÃ£o Paulo', '11987661234', 'roberto.nunes@email.com', '2023-01-12'),

('Sandra Gomes', '934.567.890-12', '1984-08-10', 'Rua Pamplona, 1453, SÃ£o Paulo', '11987662345', 'sandra.gomes@email.com', '2023-01-12'),

('Tiago Souza', '945.678.901-23', '1989-01-15', 'Av. Europa, 784, SÃ£o Paulo', '11987663456', 'tiago.souza@email.com', '2023-01-12'),

('Vanessa Moraes', '956.789.012-34', '1974-10-23', 'Rua Amauri, 350, SÃ£o Paulo', '11987664567', 'vanessa.moraes@email.com', '2023-01-12'),

('Daniel Oliveira', '967.890.123-45', '1993-12-11', 'Rua dos Pinheiros, 900, SÃ£o Paulo', '11987665678', 'daniel.oliveira@email.com', '2023-01-12'),

('Maria Clara', '978.901.234-56', '1998-03-05', 'Av. Ibirapuera, 3103, SÃ£o Paulo', '11987666789', 'maria.clara@email.com', '2023-01-12'),

('JoÃ£o Pedro', '989.012.345-67', '1981-05-27', 'Rua TabapuÃ£, 1123, SÃ£o Paulo', '11987667890', 'joao.pedro@email.com', '2023-01-12'),

('Larissa Fonseca', '991.123.456-78', '1986-11-09', 'Av. Cidade Jardim, 400, SÃ£o Paulo', '11987668901', 'larissa.fonseca@email.com', '2023-01-12'),

('Henrique Silva', '992.234.567-89', '1990-02-14', 'Av. SÃ£o Gabriel, 477, SÃ£o Paulo', '11987669012', 'henrique.silva@email.com', '2023-01-12'),

('Isabela Freitas', '993.345.678-90', '1994-07-20', 'Rua Veneza, 1000, SÃ£o Paulo', '11987670123', 'isabela.freitas@email.com', '2023-01-12'),

('Giovanna Rocha', '994.456.789-01', '1987-12-01', 'Rua Artur Azevedo, 1767, SÃ£o Paulo', '11987671234', 'giovanna.rocha@email.com', '2023-01-12'),

('Leonardo Alves', '995.567.890-12', '1988-01-22', 'Rua Joaquim Antunes, 760, SÃ£o Paulo', '11987672345', 'leonardo.alves@email.com', '2023-01-12'),

('Beatriz Santos', '996.678.901-23', '1976-06-16', 'Av. Santo Amaro, 1230, SÃ£o Paulo', '11987673456', 'beatriz.santos@email.com', '2023-01-12'),

('Carlos Eduardo', '997.789.012-34', '1972-04-04', 'Rua Estados Unidos, 1457, SÃ£o Paulo', '11987674567', 'carlos.eduardo@email.com', '2023-01-12'),

('FÃ¡bio Lopes', '998.890.123-45', '1989-08-12', 'Av. das NaÃ§Ãµes Unidas, 1889, SÃ£o Paulo', '11987675678', 'fabio.lopes@email.com', '2023-01-12'),

('Tatiane Costa', '999.901.234-56', '1995-10-30', 'Rua GuararÃ¡, 532, SÃ£o Paulo', '11987676789', 'tatiane.costa@email.com', '2023-01-12'),

('Ricardo MendonÃ§a', '991.012.345-67', '1980-03-17', 'Rua Pedroso Alvarenga, 1100, SÃ£o Paulo', '11987677890', 'ricardo.mendonca@email.com', '2023-01-12'),

('Elisa Carvalho', '992.123.456-78', '1997-05-25', 'Av. Roque Petroni JÃºnior, 1089, SÃ£o Paulo', '11987678901', 'elisa.carvalho@email.com', '2023-01-12'),

('FlÃ¡vio Barros', '993.234.567-89', '1985-09-19', 'Rua Gomes de Carvalho, 1356, SÃ£o Paulo', '11987679012', 'flavio.barros@email.com', '2023-01-12'),

('Priscila Ribeiro', '994.345.678-90', '1983-07-28', 'Rua Bandeira Paulista, 982, SÃ£o Paulo', '11987680123', 'priscila.ribeiro@email.com', '2023-01-12');


INSERT INTO produtos (nome, preco, categoria) VALUES
('Feijoada', 'Feijoada completa com arroz, farofa, couve e laranja.', 29.90, 'Prato Principal'),

('Picanha na Chapa', 'Picanha fatiada servida com alho, arroz, farofa e vinagrete.', 42.00, 'Prato Principal'),

('Moqueca Baiana', 'Moqueca de peixe e camarÃ£o, acompanhada de arroz branco e pirÃ£o.', 37.50, 'Prato Principal'),

('BobÃ³ de CamarÃ£o', 'CamarÃ£o cozido em creme de mandioca e azeite de dendÃª, servido com arroz.', 45.00, 'Prato Principal'),

('Bacalhau Ã  BrÃ¡s', 'Bacalhau desfiado, preparado com batata palha, ovos e cebola.', 38.00, 'Prato Principal'),

('Coxinha de Frango', 'Massa de batata com recheio cremoso de frango, servida frita.', 6.50, 'Aperitivo'),

('Pastel de Carne', 'Pastel frito com recheio de carne moÃ­da temperada.', 5.00, 'Aperitivo'),

('Pastel de Queijo', 'Pastel frito com recheio de queijo derretido.', 5.00, 'Aperitivo'),

('Empada de Palmito', 'Empada de massa podre recheada com creme de palmito.', 6.00, 'Aperitivo'),

('Risoto de CamarÃ£o', 'Risoto de camarÃ£o com toque de limÃ£o siciliano e alho-porÃ³.', 36.00, 'Prato Principal'),

('Escondidinho de Carne Seca', 'PurÃª de mandioca com recheio de carne seca e queijo coalho.', 32.00, 'Prato Principal'),

('Salada Caprese', 'Tomate, muÃ§arela de bÃºfala e manjericÃ£o, com azeite e vinagre balsÃ¢mico.', 22.00, 'Entrada'),

('Polenta Mole com RagÃº de LinguiÃ§a', 'Polenta cremosa servida com ragÃº de linguiÃ§a e molho de tomate.', 28.00, 'Prato Principal'),

('Frango Ã  Parmegiana', 'Peito de frango empanado coberto com queijo e molho de tomate, servido com arroz e fritas.', 35.00, 'Prato Principal'),

('SalmÃ£o Grelhado', 'SalmÃ£o grelhado servido com legumes no vapor e molho de alcaparras.', 42.00, 'Prato Principal'),

('Caipirinha de LimÃ£o', 'Tradicional caipirinha brasileira feita com cachaÃ§a, limÃ£o e aÃ§Ãºcar.', 15.00, 'Bebida'),

('Suco de MaracujÃ¡', 'Suco natural de maracujÃ¡.', 8.00, 'Bebida'),

('Chopp Gelado', 'Chopp claro, servido bem gelado.', 7.50, 'Bebida'),

('Mousse de MaracujÃ¡', 'Sobremesa leve e refrescante Ã  base de maracujÃ¡.', 12.00, 'Sobremesa'),

('Pudim de Leite', 'Pudim de leite condensado com calda de caramelo.', 10.00, 'Sobremesa');

INSERT INTO info_produtos (produto_id, descricao, ingredientes) VALUES
(1, 'FeijÃ£o preto, carne seca, costelinha, linguiÃ§a, arroz, farinha, couve, laranja', 'Distribuidora Central'),

(2, 'Picanha, alho, arroz, farofa, vinagrete', 'Carnes Boi Nobre'),

(3, 'Peixe, camarÃ£o, leite de coco, azeite de dendÃª, arroz, farinha', 'Mar & Terra Distribuidora'),

(4, 'CamarÃ£o, mandioca, leite de coco, azeite de dendÃª, arroz', 'Mar & Terra Distribuidora'),

(5, 'Bacalhau, batata, ovo, cebola, azeite', 'Importadora Lisboa'),

(6, 'Frango, batata, massa de trigo', 'AvÃ­cola SÃ£o JosÃ©'),

(7, 'Carne moÃ­da, massa de trigo', 'Carnes Boi Nobre'),

(8, 'Queijo, massa de trigo', 'LaticÃ­nios Vale do Sereno'),

(9, 'Palmito, massa de trigo, creme de leite', 'Conservas Sabor da Terra'),

(10, 'CamarÃ£o, arroz arbÃ³reo, limÃ£o siciliano, alho-porÃ³', 'Mar & Terra Distribuidora'),

(11, 'Carne seca, mandioca, queijo coalho', 'Carnes Boi Nobre e LaticÃ­nios Vale do Sereno'),

(12, 'Tomate, muÃ§arela de bÃºfala, manjericÃ£o', 'Queijaria Bela Vista e Horta Santa Luzia'),

(13, 'LinguiÃ§a, polenta, molho de tomate', 'Carnes Boi Nobre e Moinho Dourado'),

(14, 'Frango, queijo, molho de tomate, arroz, batata', 'AvÃ­cola SÃ£o JosÃ© e LaticÃ­nios Vale do Sereno'),

(15, 'SalmÃ£o, legumes, alcaparras', 'Pescados do Norte e Hortifruti Natural da Terra'),

(16, 'CachaÃ§a, limÃ£o, aÃ§Ãºcar', 'Destilaria Nacional'),

(17, 'MaracujÃ¡', 'Hortifruti Natural da Terra'),

(18, 'Malte, lÃºpulo', 'Cervejaria do Vale'),

(19, 'MaracujÃ¡, creme de leite, aÃ§Ãºcar', 'Hortifruti Natural da Terra e LaticÃ­nios Vale do Sereno'),

(20, 'Leite condensado, ovos, aÃ§Ãºcar', 'LaticÃ­nios Vale do Sereno');
CREATE TABLE pedido_itens (
    pedido_id INT,
    cliente_id INT,
    produto_id INT,
    quantidade INT,
    data_pedido DATE,
    status VARCHAR(50)
);

INSERT INTO pedido_(pedido_id, cliente_id, produto_id, quantidade, data_pedido, status) VALUES
(1, 4, 1, 2, '2024-07-01', 'ConcluÃ­do'),
(3, 4, 2, 1, '2024-07-01', 'ConcluÃ­do'),
(6, 7, 3, 1, '2024-07-01', 'ConcluÃ­do'),
(8, 7, 4, 3, '2024-07-01', 'ConcluÃ­do'),
(10, 8, 5, 2, '2024-07-02', 'Pendente'),
(15, 8, 6, 4, '2024-07-02', 'ConcluÃ­do'),
(22, 4, 7, 3, '2024-07-02', 'ConcluÃ­do'),
(18, 4, 8, 2, '2024-07-02', 'ConcluÃ­do'),
(4, 7, 9, 5, '2024-07-02', 'ConcluÃ­do'),
(6, 7, 10, 1, '2024-07-03', 'ConcluÃ­do'),
(9, 8, 11, 3, '2024-07-03', 'ConcluÃ­do'),
(11, 8, 12, 1, '2024-07-03', 'ConcluÃ­do'),
(24, 4, 13, 2, '2024-07-03', 'ConcluÃ­do'),
(27, 4, 14, 1, '2024-07-03', 'ConcluÃ­do'),
(17, 7, 15, 2, '2024-07-03', 'ConcluÃ­do'),
(7, 7, 16, 3, '2024-07-04', 'ConcluÃ­do'),
(13, 8, 17, 2, '2024-07-04', 'ConcluÃ­do'),
(25, 8, 18, 4, '2024-07-04', 'ConcluÃ­do'),
(22, 4, 19, 1, '2024-07-04', 'ConcluÃ­do'),
(2, 4, 20, 2, '2024-07-04', 'ConcluÃ­do'),
(8, 7, 2, 1, '2024-07-04', 'ConcluÃ­do'),
(11, 7, 3, 2, '2024-07-05', 'ConcluÃ­do'),
(18, 8, 4, 3, '2024-07-05', 'ConcluÃ­do'),
(22, 8, 5, 1, '2024-07-05', 'ConcluÃ­do'),
(19, 4, 6, 4, '2024-07-05', 'ConcluÃ­do'),
(28, 4, 7, 3, '2024-07-05', 'ConcluÃ­do'),
(1, 7, 8, 2, '2024-07-05', 'ConcluÃ­do'),
(7, 7, 9, 5, '2024-07-05', 'ConcluÃ­do'),
(19, 8, 10, 1, '2024-07-05', 'ConcluÃ­do'),
(15, 8, 11, 3, '2024-07-05', 'ConcluÃ­do'),
(24, 4, 12, 1, '2024-07-05', 'ConcluÃ­do'),
(12, 4, 13, 2, '2024-07-05', 'ConcluÃ­do'),
(4, 7, 14, 1, '2024-07-05', 'ConcluÃ­do'),
(9, 7, 15, 2, '2024-07-06', 'ConcluÃ­do'),
(18, 8, 16, 3, '2024-07-06', 'ConcluÃ­do'),
(5, 8, 17, 2, '2024-07-06', 'Pendente'),
(22, 4, 18, 4, '2024-07-06', 'ConcluÃ­do'),
(14, 4, 19, 1, '2024-07-06', 'Pendente'),
(19, 7, 20, 2, '2024-07-06', 'ConcluÃ­do'),
(8, 7, 1, 2, '2024-07-06', 'Pendente'),
(7, 8, 2, 1, '2024-07-06', 'ConcluÃ­do'),
(4, 8, 3, 2, '2024-07-06', 'Pendente'),
(21, 4, 4, 3, '2024-07-06', 'ConcluÃ­do'),
(4, 4, 5, 1, '2024-07-06', 'Pendente'),
(13, 7, 6, 4, '2024-07-06', 'ConcluÃ­do'),
(25, 7, 7, 3, '2024-07-06', 'Pendente'),
(7, 8, 8, 2, '2024-07-06', 'ConcluÃ­do'),
(7, 8, 8, 2, '2024-07-06', 'ConcluÃ­do'),
(12, 4, 10, 1, '2024-07-06', 'ConcluÃ­do'),
(10, 4, 11, 3, '2024-07-06', 'Pendente');

UPDATE funcionarios
SET cargo = 'GarÃ§onete', salario = 2700
WHERE cpf = '444.555.666-77';

SELECT * FROM pedido_itens
WHERE data_pedido < '2024-07-06';

SET SQL_SAFE_UPDATES = 0;

UPDATE pedido_itens
SET status = 'ConcluÃ­do'
WHERE data_pedido < '2024-07-06';

SET SQL_SAFE_UPDATES = 1; -- (opcional, mas recomendado para reativar o modo seguro);

DELETE FROM funcionarios
WHERE cpf = '222.333.444-55';