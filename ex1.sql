create schema isadoraalexandre;

create table isadoraalexandre.produto(
	numero varchar(6) NOT NULL,
	nome_comercial varchar(100),
	tipo_embalagem varchar(100),
	quantidade integer,
	preco_unitario float,
	fabricante varchar(100) REFERENCES isadoraalexandre.fabricante
	PRIMARY KEY (numero)
);

create table isadoraalexandre.fabricante(
	cgc varchar(4) NOT NULL,
	nome varchar(100),
	endereco varchar(100),
	PRIMARY KEY (cgc)
);

create table isadoraalexandre.medicamento(
	numero varchar(6) NOT NULL,
	tarja varchar(10),
	formula varchar(100),
	FOREIGN KEY (numero) REFERENCES produto(numero)
);

create table isadoraalexandre.perfumaria(
	numero varchar(6) NOT NULL,
	tipo varchar(50),
	FOREIGN KEY (numero) REFERENCES produto(numero)
);

create table isadoraalexandre.venda(
	data_venda varchar(12),
	numero_nota varchar(10),
	nome_cliente varchar (100),
	cidade_cliente varchar(100),
	PRIMARY KEY (numero_nota)
);

create table isadoraalexandre.perfumariavenda(
	quantidade integer,
	imposto float
);

create table isadoraalexandre.medicamentoreceitavenda(
	numero varchar(6) REFERENCES isadoraalexandre.medicamento,
	numero_nota varchar(10) REFERENCES isadoraalexandre.venda,
	quantidade integer,
	imposto float
	receita varchar(10)
);

create table isadoraalexandre.receitamedica(
	crm varchar(10) NOT NULL,
	numero varchar(10) NOT NULL,
	data varchar(12),
	nome_medico varchar(100)
	PRIMARY KEY (crm, numero)
);

create table isadoraalexandre.perfumariavenda(
	numero varchar(6) REFERENCES isadoraalexandre.perfumaria,
	numero_nota varchar(10) REFERENCES isadoraalexandre.venda
);
