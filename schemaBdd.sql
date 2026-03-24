CREATE TABLE PARCELA (
    num_boleto INT PRIMARY KEY,
    data_vencimento DATE NOT NULL,
    num_parcela CHAR(12) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    quitada BOOLEAN NOT NULL,
    data_pag DATETIME NOT NULL,
    valor_pag DECIMAL(10,2) NOT NULL,
    id_matricula INT REFERENCES 
        MATRICULA(id_matricula)
);

CREATE TABLE MATRICULA (
    id_matricula INT PRIMARY KEY,
    data_matricula DATE NOT NULL,
    status BOOLEAN
);

CREATE TABLE HISTORICO (
    data_conc DATE NOT NULL,
    id_matricula INT NOT NULL REFERENCES
        MATRICULA(id_matricula),
);

CREATE TABLE CURSO (
    id_curso INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE CONTEM (
    status BOOLEAN,
    id_matricula INT NOT NULL REFERENCES
        MATRICULA(id_matricula),
    id_ano INT NOT NULL REFERENCES
        ANO(id_ano)
);

CREATE TABLE ANO (
    id_ano INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE ESTUDANTE (
    cpf_estudante CHAR(11) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    telefone CHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,
    complemento VARCHAR(15) NOT NULL,
    cep CHAR(8) NOT NULL,
    logradouro VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL
);

CREATE TABLE CURSA (
    notaB1 DECIMAL(4,2),
    notaB2 DECIMAL(4,2),
    notaB3 DECIMAL(4,2),
    notaB4 DECIMAL(4,2),
    notaRec DECIMAL(4,2),
    id_disciplina INT NOT NULL REFERENCES
        DISCIPLINA(id_disciplina),
    cpf_estudante CHAR(11) NOT NULL REFERENCES
        ESTUDANTE(cpf_estudante),
    PRIMARY KEY (cpf_estudante, id_disciplina)
);

CREATE TABLE ALOCADO_EM (
    num_chamada INT,
    data_remanejamento DATE,
    nome_turma VARCHAR(100) REFERENCES
        TURMA(nome_turma),
    cpf_estudante CHAR(11) REFERENCES
        ESTUDANTE(cpf_estudante),
    PRIMARY KEY (cpf_estudante, nome_turma)
);

CREATE TABLE DISCIPLINA (
    id_disciplina INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cpf_professor CHAR(11) NOT NULL REFERENCES
        PROFESSOR(cpf_professor),
    id_curso INT NOT NULL REFERENCES
        CURSO(id_curso)
);

CREATE TABLE TURMA (
    nome VARCHAR(100) PRIMARY KEY,
    sala VARCHAR(50) NOT NULL,
    id_ano INT NOT NULL REFERENCES
        ANO(id_ano),
);

CREATE TABLE PROFESSOR (
    cpf CHAR(11) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    telefone CHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,
    complemento VARCHAR(15) NOT NULL,
    cep CHAR(8) NOT NULL,
    logradouro VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL
)