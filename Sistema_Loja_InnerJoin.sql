create database felipeSa;

use felipeSa;

create table clientes (
id_cliente int primary key auto_increment,
nome varchar(100),
email varchar(100),
telefone varchar(100)
);

create table funcionarios (
id_funcionario int primary key auto_increment,
nome varchar(100),
cargo varchar(100)

);

create table produtos(
id_produto int primary key auto_increment,
descricao varchar(100),
preco decimal(10,2)

);

create table pedidos (
id_pedido int primary key auto_increment,
data_pedido date,
id_cliente int,
id_funcionario int,
foreign key (id_cliente) references clientes(id_cliente),
foreign key (id_funcionario) references funcionarios(id_funcionario)
);

create table item_pedidos (
id_item int primary key auto_increment,
id_pedido int,
id_produto int,
quantidade int,
foreign key (id_pedido) references pedidos(id_pedido),
foreign key (id_produto) references produtos(id_produto)
);

insert into clientes value 
(1, "João Silva","joao@email.com","(11) 9999-1111"),
(2 ,"Maria Santos","maria@email.com","(11) 9888-2222");

insert into funcionarios value 
(1, "Carlos Lima","Vendedor"),
(2, "Ana Costa","Gerente");

insert into produtos value
(1, "Notebook",3500.00),
(2, "Mouse",120.00);

insert into pedidos value 
(1, "2025-01-10",1, 1),
(2, "2025-01-12",2, 2);

insert into item_pedidos value 
(1, 1,1,1),
(2, 2,2,2);

SELECT 
    pedi.id_pedido, 
    pedi.data_pedido, 
    clie.nome
FROM pedidos pedi
INNER JOIN clientes clie ON pedi.id_cliente = clie.id_cliente;
