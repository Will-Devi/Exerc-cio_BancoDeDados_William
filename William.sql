-- ==================================================
-- ESCOLA: Centro Paula Souza - ETEC
-- PROFESSORA: Tuji
-- ALUNO: [William da S. Costa]
-- TURMA: [2°Modulo, Turma B]
-- DATA: 16/03/2026
-- ==================================================
-- ESCOLA: Centro Paula Souza - ETEC
-- PROFESSORA: Tuji
-- ALUNO: William da S. Costa
-- TURMA: 2°Modulo, Turma B
-- DATA: 16/03/2026
-- ==================================================

-- 1. Criar banco
DROP DATABASE IF EXISTS William;
CREATE DATABASE William;
USE William;

-- 2. Tabela Estado
CREATE TABLE Estado (
    Codigo INT PRIMARY KEY,
    Estado VARCHAR(30) NOT NULL,
    Sigla VARCHAR(2) NOT NULL
);

ALTER TABLE Estado ADD COLUMN Capital VARCHAR(50) NOT NULL AFTER Codigo;

-- 3. Tabela Cidade
CREATE TABLE Cidade (
    Codigo INT PRIMARY KEY,
    Cidade VARCHAR(30) NOT NULL,
    Estado INT NOT NULL
);

-- 4. Tabela Clientes
CREATE TABLE Clientes (
    Codigo INT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    Endereco VARCHAR(150) NOT NULL,
    Complemento VARCHAR(15),
    Bairro VARCHAR(20),
    Cidade INT NOT NULL,
    Estado INT NOT NULL,
    CEP VARCHAR(9) NOT NULL
);

-- 5. Chaves estrangeiras
ALTER TABLE Cidade ADD CONSTRAINT fk_cidade_estado FOREIGN KEY (Estado) REFERENCES Estado(Codigo);
ALTER TABLE Clientes ADD CONSTRAINT fk_cliente_cidade FOREIGN KEY (Cidade) REFERENCES Cidade(Codigo);
ALTER TABLE Clientes ADD CONSTRAINT fk_cliente_estado FOREIGN KEY (Estado) REFERENCES Estado(Codigo);

-- 6. Inserir Estados
INSERT INTO Estado (Codigo, Estado, Capital, Sigla) VALUES
(1, 'Distrito Federal', 'Brasília', 'DF'),
(2, 'Sao Paulo', 'Sao Paulo', 'SP'),
(3, 'Rio de Janeiro', 'Rio de Janeiro', 'RJ'),
(4, 'Bahia', 'Salvador', 'BA'),
(5, 'Espirito Santo', 'Vitoria', 'ES');

-- 7. Inserir Cidades
INSERT INTO Cidade (Codigo, Cidade, Estado) VALUES
(1, 'Brasilia', 1),
(2, 'Sao Paulo', 2),
(3, 'Osasco', 2),
(4, 'Rio de Janeiro', 3),
(5, 'Salvador', 4);
