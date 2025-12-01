create table produto(
	numero varchar(6) NOT NULL,
	nome_comercial varchar(100),
	tipo_embalagem varchar(100),
	quantidade integer,
	preco_unitario float,
	PRIMARY KEY (numero)
);

create table fabricante(
	cgc varchar(4) NOT NULL,
	nome varchar(100),
	endereco varchar(100),
	PRIMARY KEY (cgc)
);

create table medicamento(
	numero varchar(6) NOT NULL,
	tarja varchar(10),
	formula varchar(100),
	FOREIGN KEY (numero) REFERENCES produto(numero)
);

create table perfumaria(
	numero varchar(6) NOT NULL,
	tipo varchar(50),
	FOREIGN KEY (numero) REFERENCES produto(numero)
);

create table venda(
	data_venda varchar(12),
	numero_nota varchar(10),
	nome_cliente varchar (100),
	cidade_cliente varchar(100),
	PRIMARY KEY (numero_nota)
);

create table perfumariavenda(
	quantidade integer,
	imposto float
);
create table receitamedica(
	crm varchar(10) NOT NULL,
	numero varchar(10) NOT NULL,
	data varchar(12),
	nome_medico varchar(100),
	PRIMARY KEY (crm, numero)
);

create table medicamentoreceitavenda(
	numero varchar(6) NOT NULL,
	numero_nota varchar(10) NOT NULL,
	quantidade integer,
	imposto float,
	receita varchar(10)
);


ALTER TABLE produto
ADD cod_fabricante varchar(4);

ALTER TABLE produto
ADD FOREIGN KEY (cod_fabricante) REFERENCES fabricante(cgc)
--FUNCIONOU
insert into fabricante (cgc, nome, endereco)
values('ABCD','A','Rua X');
insert into fabricante (cgc, nome, endereco)
values('EFGH','B','Rua Y');

ALTER TABLE produto RENAME COLUMN cod_fabricante TO cgc;

insert into produto (numero, nome_comercial, tipo_embalagem,
quantidade, preco_unitario, cgc)
values('000001','A', 'V', 1, 54.56, 'ABCD');
insert into produto (numero, nome_comercial, tipo_embalagem,
quantidade, preco_unitario, cgc)
values('000004','B', 'V', 30, 20.0, 'EFGH');
insert into medicamento(numero, tarja, formula)
values('000004', 'TB', 'P');

--NAO FUNCIONA
insert into produto (numero, nome_comercial, tipo_embalagem,
quantidade, preco_unitario, cgc)
values('000030','B', 'V', 30, 20.0, 'EGFH');
insert into medicamento(numero, tarja, formula)
values('000055', 'TB', 'P');

insert into produto(numero,nome_comercial,tipo_embalagem,quantidade,preco_unitario)
values('000030', 'perfume A','P',30,60.00);
insert into perfumaria(numero,tipo)
values('000030','rosa');

ALTER TABLE perfumariavenda ADD numero varchar(6);
ALTER TABLE perfumariavenda ADD numero_nota varchar(10);

ALTER TABLE perfumaria ADD PRIMARY KEY (numero);
ALTER TABLE medicamento ADD PRIMARY KEY (numero);

ALTER TABLE perfumariavenda
ADD FOREIGN KEY (numero) REFERENCES perfumaria(numero);
ALTER TABLE perfumariavenda
ADD FOREIGN KEY (numero_nota) REFERENCES venda(numero_nota);
ALTER TABLE perfumariavenda
ADD PRIMARY KEY (numero,numero_nota);

ALTER TABLE medicamentoreceitavenda
ADD FOREIGN KEY (numero) REFERENCES medicamento(numero);
ALTER TABLE medicamentoreceitavenda
ADD FOREIGN KEY (numero_nota) REFERENCES venda(numero_nota);


insert into receitamedica(crm,numero,data,nome_medico)
values('0222','6000','20/20/2010','jao');

insert into venda(data_venda,numero_nota,nome_cliente,cidade_cliente)
values('20/20/2020','2000','jorge','jf');

insert into medicamentoreceitavenda(numero,numero_nota,quantidade,imposto)
values('000004','2000',6,20.60);

ALTER TABLE medicamentoreceitavenda ADD crm varchar(10);
ALTER TABLE medicamentoreceitavenda RENAME COLUMN receita TO numero_receita;

ALTER TABLE medicamentoreceitavenda
ADD FOREIGN KEY (numero_receita) REFERENCES receitamedica(numero);
ALTER TABLE medicamentoreceitavenda
ADD FOREIGN KEY (crm) REFERENCES receitamedica(crm);


insert into perfumariavenda(numero_nota,numero, imposto,quantidade)
values ('2000','000030',100.00,50);

insert into venda(data_venda, numero_nota, nome_cliente)
values('20/01/2014', '0001', 'Victor Stroele');
