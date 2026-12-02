CREATE TABLE Sessao (
    ID_sessao INT PRIMARY KEY,
    Token VARCHAR(255) UNIQUE,
    ID_Cliente INT,
    Criada_em VARCHAR(100),
    Expira_em VARCHAR(100),
    IP VARCHAR(100)
);

CREATE TABLE Cliente (
    ID_Cliente INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF INT,
    Email VARCHAR(100) UNIQUE,
    Senha VARCHAR(100),
    Telefone VARCHAR(100),
    CEP VARCHAR(100),
    Logadouro VARCHAR(100),
    Numero INT,
    Cidade VARCHAR(100),
    UF VARCHAR(100)
);

CREATE TABLE Favorito (
    ID_Favorito INT PRIMARY KEY,
    ID_Cliente INT,
    ID_Conta INT,
    Apelido VARCHAR(100),
    Criado_em VARCHAR(100)
);

CREATE TABLE Agencia (
    ID_Agencia INT PRIMARY KEY,
    Numero INT UNIQUE,
    Nome VARCHAR(100),
    Cidade VARCHAR(100)
);

CREATE TABLE Conta (
    ID_Conta INT PRIMARY KEY,
    Numero INT UNIQUE,
    ID_Cliente INT,
    ID_Agencia INT,
    Senha_Transicao VARCHAR(100),
    Saldo DECIMAL,
    Statuto BOOLEAN,
    Aberta_em VARCHAR(200)
);

CREATE TABLE Transferencia (
    ID_Transferencia INT PRIMARY KEY,
    ID_Conta_Origem INT,
    ID_Conta_Destino INT,
    Valor DECIMAL,
    Descricao VARCHAR(255),
    Realizada_em VARCHAR(100)
);

CREATE TABLE tipo_operacao (
    ID_Tipo INT PRIMARY KEY,
    Codigo VARCHAR(50) UNIQUE,
    Descricao VARCHAR(200),
    Sinal VARCHAR(100)
);

CREATE TABLE Operacao (
    ID_Operacao INT PRIMARY KEY,
    ID_Conta INT,
    ID_Tipo INT,
    ID_Transferencia INT,
    Valor DECIMAL,
    Saldo_Apos DECIMAL,
    Realizada_em VARCHAR(100)
);