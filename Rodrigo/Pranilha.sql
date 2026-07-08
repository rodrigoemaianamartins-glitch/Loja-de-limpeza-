create database Materiaslimpeza;
use Materiaslimpeza;

create table Sabão (
id int auto_increment primary key,
titulo varchar(100) not null unique,
descricao text,
quantidade int,
valor_unitario decimal(10,2)
);

create table Detergente (
id int auto_increment primary key,
titulo varchar(100) not null unique,
descricao text,
quantidade int,
valor_unitario decimal(10,2)
);

create table Amaciante (
id int auto_increment primary key,
titulo varchar(100) not null unique,
descricao text,
quantidade int,
valor_unitario decimal(10,2)
);

create table Desinfetante (
id int auto_increment primary key,
titulo varchar(100) not null unique,
descricao text,
quantidade int,
valor_unitario decimal(10,2)
);

-- Inserts para Sabão
select * from Sabão;
insert into Sabão 
(titulo, descricao, quantidade, valor_unitario)
values
("Sabão de Coco",
"Um sabão natural e eficaz para limpeza.",
50,
5.50);

select * from Detergente;
insert into Detergente 
(titulo, descricao, quantidade, valor_unitario)
values
("Detergente de Limpeza",
"Um detergente eficaz para limpeza.",
35,
8.75);

select * from Amaciante;
insert into Amaciante 
(titulo, descricao, quantidade, valor_unitario)
values
("Amaciante de Tecidos",
"Um amaciante natural e eficaz para limpeza.",
25,
6.90);

select * from Desinfetante;
insert into Desinfetante 
(titulo, descricao, quantidade, valor_unitario)
values
("Desinfetante Multiuso",
"Desinfetante poderoso para eliminar germes e bactérias.",
40,
7.20);

CREATE VIEW vw_estoque AS
SELECT 
    'Sabão' AS categoria,
    titulo AS produto,
    quantidade,
    valor_unitario,
    (quantidade * valor_unitario) AS valor_total
FROM Sabão

UNION ALL

SELECT 
    'Detergente' AS categoria,
    titulo AS produto,
    quantidade,
    valor_unitario,
    (quantidade * valor_unitario) AS valor_total
FROM Detergente

UNION ALL

SELECT 
    'Amaciante' AS categoria,
    titulo AS produto,
    quantidade,
    valor_unitario,
    (quantidade * valor_unitario) AS valor_total
FROM Amaciante

UNION ALL

SELECT 
    'Desinfetante' AS categoria,
    titulo AS produto,
    quantidade,
    valor_unitario,
    (quantidade * valor_unitario) AS valor_total
FROM Desinfetante;

SELECT * FROM vw_estoque;
SELECT categoria, SUM(valor_total) AS total_categoria FROM vw_estoque GROUP BY categoria;
SELECT SUM(valor_total) AS valor_total_estoque FROM vw_estoque;