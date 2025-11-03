-- Criação do banco
CREATE DATABASE IF NOT EXISTS bi_hotel;
USE bi_hotel;

-- Criação do usuário
CREATE USER 'pentaho'@'%' IDENTIFIED BY '123456';
GRANT ALL PRIVILEGES ON *.* TO 'pentaho'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;

-- Dimensão Cliente
CREATE TABLE d_cliente (
    id_cliente INT PRIMARY KEY,
    nome_cliente VARCHAR(60),
    cidade VARCHAR(40)
);

-- Inserção de 15 clientes
INSERT INTO d_cliente (id_cliente, nome_cliente, cidade) VALUES
(201, 'Carlos Almeida', 'Pouso Alegre'),
(202, 'Juliana Souza', 'Poços de Caldas'),
(203, 'Rafael Martins', 'Campinas'),
(204, 'Beatriz Lopes', 'Itajubá'),
(205, 'Lucas Santos', 'São Paulo'),
(206, 'Paula Carvalho', 'Belo Horizonte'),
(207, 'Felipe Costa', 'Varginha'),
(208, 'Carolina Moura', 'Taubaté'),
(209, 'Eduardo Lima', 'São José dos Campos'),
(210, 'Fernanda Reis', 'Lavras'),
(211, 'Marcos Tavares', 'Guaratinguetá'),
(212, 'Tatiane Rocha', 'Limeira'),
(213, 'Rodrigo Ramos', 'Mogi Guaçu'),
(214, 'Camila Dias', 'Itapeva'),
(215, 'Vinícius Pereira', 'Campestre');

-- Dimensão Data
CREATE TABLE d_data (
    data_id INT PRIMARY KEY,
    data DATE,
    mes INT,
    ano INT
);

-- Inserção de 15 datas
INSERT INTO d_data (data_id, data, mes, ano) VALUES
(20251010, '2025-10-10', 10, 2025),
(20251011, '2025-10-11', 10, 2025),
(20251012, '2025-10-12', 10, 2025),
(20251013, '2025-10-13', 10, 2025),
(20251014, '2025-10-14', 10, 2025),
(20251015, '2025-10-15', 10, 2025),
(20251016, '2025-10-16', 10, 2025),
(20251017, '2025-10-17', 10, 2025),
(20251018, '2025-10-18', 10, 2025),
(20251019, '2025-10-19', 10, 2025),
(20251020, '2025-10-20', 10, 2025),
(20251021, '2025-10-21', 10, 2025),
(20251022, '2025-10-22', 10, 2025),
(20251023, '2025-10-23', 10, 2025),
(20251024, '2025-10-24', 10, 2025);

-- Fato Reservas
CREATE TABLE f_reservas (
    id_cliente INT,
    data_id INT,
    tipo_quarto VARCHAR(30),
    valor_reserva DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES d_cliente(id_cliente),
    FOREIGN KEY (data_id) REFERENCES d_data(data_id)
);

-- Inserção de 50 registros de reservas
INSERT INTO f_reservas (id_cliente, data_id, tipo_quarto, valor_reserva)
SELECT
    201 + FLOOR(RAND()*15),
    20251010 + FLOOR(RAND()*15),
    ELT(1 + FLOOR(RAND()*3), 'Standard', 'Luxo', 'Suíte Master'),
    ROUND(200 + RAND()*800, 2)
FROM
    (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
     UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
     UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15
     UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20
     UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25
     UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30
     UNION SELECT 31 UNION SELECT 32 UNION SELECT 33 UNION SELECT 34 UNION SELECT 35
     UNION SELECT 36 UNION SELECT 37 UNION SELECT 38 UNION SELECT 39 UNION SELECT 40
     UNION SELECT 41 UNION SELECT 42 UNION SELECT 43 UNION SELECT 44 UNION SELECT 45
     UNION SELECT 46 UNION SELECT 47 UNION SELECT 48 UNION SELECT 49 UNION SELECT 50) AS tmp;