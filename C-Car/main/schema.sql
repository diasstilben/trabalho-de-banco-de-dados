-- Banco de dados da CCAR (SQLite)
-- A ordem importa para a leitura: primeiro as tabelas que são apontadas pelas outras.

PRAGMA foreign_keys = ON;

-- ================= PESSOAS =================

CREATE TABLE Cliente (
    cpf             CHAR(11)     NOT NULL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    data_nascimento DATE         NOT NULL,
    email           VARCHAR(100) UNIQUE
);

CREATE TABLE Telefone_Cliente (
    id          INTEGER     PRIMARY KEY,
    numero      VARCHAR(15) NOT NULL,
    cpf_cliente CHAR(11)    NOT NULL,
    FOREIGN KEY (cpf_cliente) REFERENCES Cliente(cpf) ON DELETE CASCADE
);

CREATE TABLE Cargo (
    id   INTEGER     PRIMARY KEY,
    nome VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Funcionario (
    cpf             CHAR(11)      NOT NULL PRIMARY KEY,
    nome            VARCHAR(100)  NOT NULL,
    data_nascimento DATE          NOT NULL,
    email           VARCHAR(100)  UNIQUE,
    data_admissao   DATE          NOT NULL,
    salario         DECIMAL(10,2) NOT NULL,
    id_cargo        INTEGER       NOT NULL,
    cpf_chefe       CHAR(11),     -- vazio para o próprio chefe
    FOREIGN KEY (id_cargo)  REFERENCES Cargo(id),
    FOREIGN KEY (cpf_chefe) REFERENCES Funcionario(cpf)
);

CREATE TABLE Telefone_Funcionario (
    id              INTEGER     PRIMARY KEY,
    numero          VARCHAR(15) NOT NULL,
    cpf_funcionario CHAR(11)    NOT NULL,
    FOREIGN KEY (cpf_funcionario) REFERENCES Funcionario(cpf) ON DELETE CASCADE
);

CREATE TABLE Vendedor (
    cpf                 CHAR(11)     NOT NULL PRIMARY KEY,
    percentual_comissao DECIMAL(5,2) NOT NULL DEFAULT 2,
    FOREIGN KEY (cpf) REFERENCES Funcionario(cpf)
);

-- ================= ESTOQUE =================

CREATE TABLE Status_Carro (
    id   INTEGER     PRIMARY KEY,
    nome VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Carro (
    chassi      CHAR(17)      NOT NULL PRIMARY KEY,
    marca       VARCHAR(50)   NOT NULL,
    modelo      VARCHAR(100)  NOT NULL,
    ano         INTEGER       NOT NULL,
    km          INTEGER       NOT NULL DEFAULT 0,
    cor         VARCHAR(30),
    qtd_de_donos INTEGER      NOT NULL DEFAULT 0,
    preco       DECIMAL(12,2) NOT NULL,
    id_status   INTEGER       NOT NULL,
    FOREIGN KEY (id_status) REFERENCES Status_Carro(id)
);

-- ================= VENDAS =================

CREATE TABLE Forma_Pagamento (
    id   INTEGER     PRIMARY KEY,
    nome VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Venda (
    id                  INTEGER       PRIMARY KEY,
    data                DATE          NOT NULL,
    valor               DECIMAL(12,2) NOT NULL,
    percentual_comissao DECIMAL(5,2)  NOT NULL,  -- percentual no dia da venda
    id_forma_pagamento  INTEGER       NOT NULL,
    cpf_cliente         CHAR(11)      NOT NULL,
    cpf_vendedor        CHAR(11)      NOT NULL,
    chassi_carro        CHAR(17)      NOT NULL UNIQUE,  -- cada carro é vendido uma vez
    FOREIGN KEY (id_forma_pagamento) REFERENCES Forma_Pagamento(id),
    FOREIGN KEY (cpf_cliente)        REFERENCES Cliente(cpf),
    FOREIGN KEY (cpf_vendedor)       REFERENCES Vendedor(cpf),
    FOREIGN KEY (chassi_carro)       REFERENCES Carro(chassi)
);
