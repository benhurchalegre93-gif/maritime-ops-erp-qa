CREATE TABLE embarcacoes (
    id INTEGER PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    imo VARCHAR(20) UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    status_operacional VARCHAR(30) NOT NULL
);

CREATE TABLE operacoes_atracacao (
    id INTEGER PRIMARY KEY,
    embarcacao_id INTEGER NOT NULL REFERENCES embarcacoes(id),
    porto VARCHAR(100) NOT NULL,
    data_chegada TIMESTAMP NOT NULL,
    data_saida TIMESTAMP
);

CREATE TABLE chamados_ti (
    id INTEGER PRIMARY KEY,
    embarcacao_id INTEGER REFERENCES embarcacoes(id),
    modulo_erp VARCHAR(60) NOT NULL,
    prioridade VARCHAR(20) NOT NULL,
    status VARCHAR(30) NOT NULL,
    data_abertura TIMESTAMP NOT NULL,
    data_fechamento TIMESTAMP
);
