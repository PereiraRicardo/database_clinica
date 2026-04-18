-- ==========================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ==========================================

CREATE DATABASE clinica;

-- ==========================================
-- CRIAÇÃO DAS TABELAS
-- ==========================================

CREATE TABLE medicos (
    id         BIGSERIAL    PRIMARY KEY,
    nome       VARCHAR(150) NOT NULL,
    crm        VARCHAR(20)  NOT NULL UNIQUE,
    especialidade VARCHAR(100) NOT NULL,
    telefone   VARCHAR(20),
    status     VARCHAR(20)  NOT NULL DEFAULT 'ATIVO'
);

CREATE TABLE pacientes (
    id            BIGSERIAL    PRIMARY KEY,
    nome          VARCHAR(150) NOT NULL,
    cpf           VARCHAR(14)  NOT NULL UNIQUE,
    data_nascimento DATE        NOT NULL,
    telefone      VARCHAR(20),
    email         VARCHAR(150),
    status        VARCHAR(20)  NOT NULL DEFAULT 'ATIVO'
);

CREATE TABLE consultas (
    id           BIGSERIAL      PRIMARY KEY,
    medico_id    BIGINT         NOT NULL,
    paciente_id  BIGINT         NOT NULL,
    data_consulta TIMESTAMP     NOT NULL,
    valor        NUMERIC(10,2)  NOT NULL,
    status       VARCHAR(20)    NOT NULL DEFAULT 'AGENDADA',
    observacoes  TEXT,
    CONSTRAINT fk_consultas_medico
        FOREIGN KEY (medico_id)   REFERENCES medicos(id),
    CONSTRAINT fk_consultas_paciente
        FOREIGN KEY (paciente_id) REFERENCES pacientes(id)
);

CREATE TABLE log_consultas (
    id           BIGSERIAL   PRIMARY KEY,
    consulta_id  BIGINT,
    acao         VARCHAR(20) NOT NULL,
    data_acao    TIMESTAMP   NOT NULL DEFAULT NOW(),
    detalhes     TEXT
);