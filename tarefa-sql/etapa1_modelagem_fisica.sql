CREATE DATABASE ufrj_db;
USE ufrj_db;

CREATE TABLE Pessoa (
  CPF VARCHAR(11) PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  data_nascimento DATE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  tipo ENUM('ALUNO', 'PROFESSOR') NOT NULL
);

CREATE TABLE Unidade (
  codigo VARCHAR(10) PRIMARY KEY,
  nome VARCHAR(100) NOT NULL
);

CREATE TABLE Curso (
  codigo VARCHAR(10) PRIMARY KEY, 
  nome VARCHAR(100) NOT NULL,
  codigo_unidade VARCHAR(10) NOT NULL,
  FOREIGN KEY (codigo_unidade) REFERENCES Unidade(codigo)
);

CREATE TABLE Alunos (
  DRE VARCHAR(9) PRIMARY KEY,            
  CPF VARCHAR(11) NOT NULL UNIQUE,       
  codigo_curso VARCHAR(10) NOT NULL,     
  FOREIGN KEY (CPF) REFERENCES Pessoa(CPF),
  FOREIGN KEY (codigo_curso) REFERENCES Curso(codigo)
);

CREATE TABLE CRID (
    dre_aluno VARCHAR(9) NOT NULL,
    semestre VARCHAR(7) NOT NULL CHECK (semestre REGEXP '^[0-9]{4}\.[1-2]$'),  -- Valida formato 'AAAA.S'
    data_geracao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- Data automática,
    PRIMARY KEY (dre_aluno, semestre),  -- Chave primária composta
    FOREIGN KEY (dre_aluno) REFERENCES Alunos(DRE)
);

CREATE TABLE Professor (
  registro INT PRIMARY KEY,
  titulacao VARCHAR(100) NOT NULL,
  CPF VARCHAR(11) NOT NULL UNIQUE,
  FOREIGN KEY (CPF) REFERENCES Pessoa(CPF)
);

CREATE TABLE Disciplina (
  codigo VARCHAR(10) PRIMARY KEY, 
  -- Valida formato 'ABC123'
  nome VARCHAR(100) NOT NULL
);

CREATE TABLE Turma (
  codigo VARCHAR(5) PRIMARY KEY,
  ano INT NOT NULL CHECK (ano >= 1920),
  horario TIME NOT NULL,
  semestre VARCHAR(7) NOT NULL CHECK (semestre REGEXP '^[0-9]{4}\.[1-2]$'),
  sala VARCHAR(5) NOT NULL,
  codigo_disciplina VARCHAR(10) NOT NULL,
  registro_professor INT NOT NULL,
  FOREIGN KEY (codigo_disciplina) REFERENCES Disciplina (codigo),
  FOREIGN KEY (registro_professor) REFERENCES Professor (registro)
);

CREATE TABLE CRID_Turma (
    dre_aluno VARCHAR(9) NOT NULL,
    semestre VARCHAR(7) NOT NULL,
    codigo_turma VARCHAR(5) NOT NULL,
    PRIMARY KEY (dre_aluno, semestre, codigo_turma),  -- Chave primária composta
    FOREIGN KEY (dre_aluno, semestre) REFERENCES CRID(dre_aluno, semestre),
    FOREIGN KEY (codigo_turma) REFERENCES Turma(codigo)
);

CREATE TABLE Historico (
    dre_aluno VARCHAR(9) NOT NULL,
    semestre VARCHAR(7) NOT NULL,
    codigo_turma VARCHAR(5) NOT NULL,
    nota_final DECIMAL(4,2) CHECK (nota_final BETWEEN 0 AND 10),  -- Nota válida
    frequencia DECIMAL(5,2) CHECK (frequencia BETWEEN 0 AND 100),  -- % válido
    resultado ENUM('APROVADO', 'REPROVADO', 'TRANCADO') NOT NULL,
    PRIMARY KEY (dre_aluno, semestre, codigo_turma),
    FOREIGN KEY (dre_aluno, semestre) REFERENCES CRID(dre_aluno, semestre),
    FOREIGN KEY (codigo_turma) REFERENCES Turma(codigo),
  	CHECK (
        (resultado = 'APROVADO' AND nota_final >= 5 AND frequencia >= 75) OR
        (resultado = 'REPROVADO' AND (nota_final < 5 OR frequencia < 75)) OR
        (resultado = 'TRANCADO' AND nota_final IS NULL AND frequencia IS NULL)
    )
);