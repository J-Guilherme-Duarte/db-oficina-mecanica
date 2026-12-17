-- Criando as tabelas
CREATE TABLE IF NOT EXISTS cliente (
    id_cliente INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    cpf VARCHAR(50) NOT NULL,
    telefone VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS veiculo (
    id_veiculo INT NOT NULL,
    placa VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano INT NOT NULL,
    id_dono INT NOT NULL
);

CREATE TABLE IF NOT EXISTS mecanico (
    id_mecanico INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    especialidade VARCHAR(50),
    id_supervisor INT
);

CREATE TABLE IF NOT EXISTS servico (
    id_servico INT NOT NULL,
    preco INT NOT NULL,
    descricao VARCHAR(50),
    id_veiculo INT NOT NULL,
    id_mecanico INT NOT NULL
);

CREATE TABLE IF NOT EXISTS ordem_servico (
    id_os INT NOT NULL,
    data_abertura DATE NOT NULL,
    data_conclusao DATE,
    status VARCHAR(50),
    id_servico INT NOT NULL
);

CREATE TABLE IF NOT EXISTS peca (
    id_peca INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    preco INT NOT NULL,
    quantidade INT NOT NULL
);

CREATE TABLE IF NOT EXISTS servico_peca (
    id_servico INT NOT NULL,
    quantidade INT NOT NULL,
    preco_cobrado INT NOT NULL,
    id_peca INT NOT NULL
);

-- Criando as constraints

alter table cliente add constraint pk_cliente primary key (id_cliente);
alter table veiculo add constraint pk_veiculo primary key (id_veiculo);
alter table mecanico add constraint pk_mecanico primary key (id_mecanico);
alter table servico add constraint pk_servico primary key (id_servico);
alter table ordem_servico add constraint pk_ordem_servico primary key (id_os);
alter table peca add constraint pk_peca primary key (id_peca);
alter table servico_peca add constraint pk_servico_peca primary key (id_servico, id_peca);

alter table veiculo add constraint fk_veiculo_cliente foreign key (id_dono) references cliente(id_cliente);
alter table mecanico add constraint fk_mecanico_supervisor foreign key (id_supervisor) references mecanico(id_mecanico);
alter table servico add constraint fk_servico_veiculo foreign key (id_veiculo) references veiculo(id_veiculo);
alter table servico add constraint fk_servico_mecanico foreign key (id_mecanico) references mecanico(id_mecanico);
alter table ordem_servico add constraint fk_ordem_servico_servico foreign key (id_servico) references servico(id_servico);
alter table servico_peca add constraint fk_servico_peca_servico foreign key (id_servico) references servico(id_servico);
alter table servico_peca add constraint fk_servico_peca_peca foreign key (id_peca) references peca(id_peca);

alter table cliente add constraint uq_cliente_cpf unique (cpf);
alter table veiculo add constraint uq_placa_veiculo unique (placa);
alter table ordem_servico add constraint uq_os_servico unique (id_servico);