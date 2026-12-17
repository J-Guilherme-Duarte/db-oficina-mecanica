![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-blue)
![Modelagem](https://img.shields.io/badge/Modelagem-DER%20%7C%20L%C3%B3gico-orange)
![DBeaver](https://img.shields.io/badge/DBeaver-Tool-green)
![Database](https://img.shields.io/badge/Database-Project-red)
![Status](https://img.shields.io/badge/status-concluded-brightgreen)
# Sistema de Oficina Mecânica // Projeto Final Banco de Dados

Banco de dados relacional desenvolvido para o gerenciamento completo de uma oficina mecânica, substituindo o controle manual por uma estrutura íntegra e escalável.

Este projeto modela e implementa o funcionamento real de uma oficina, permitindo cadastrar clientes, veículos, mecânicos, estoque de peças, serviços e ordens de serviço, além de fornecer 9 relatórios gerenciais em SQL para apoiar decisões de atendimento, estoque e gestão.

## Funcionalidades

- Cadastro completo de clientes (com ou sem veículos vinculados)
- Cadastro e gerenciamento de veículos por cliente
- Controle de equipe de mecânicos com hierarquia de supervisão (autorrelacionamento)
- Registro de serviços vinculados a veículos e mecânicos responsáveis
- Geração automática de Ordem de Serviço (relação 1:1 com o serviço)
- Controle de estoque de peças com registro de preço base
- Associação de múltiplas peças por serviço com histórico de preço cobrado (`servico_peca`)
- 9 consultas analíticas (relatórios SQL) para apoio à tomada de decisão

## Tecnologias Utilizadas

- SQL
- Modelagem Entidade-Relacionamento (DER)
- Modelagem Lógica Relacional
- DBeaver (gerenciamento e execução dos scripts)

## Arquitetura do Banco de Dados

O banco foi projetado seguindo boas práticas de modelagem relacional, com **7 tabelas principais** e **17 constraints de integridade**:

- **7 `PRIMARY KEY`:** identificação única em todas as tabelas (incluindo chave primária composta `(id_servico, id_peca)` na tabela associativa `servico_peca`)
- **7 `FOREIGN KEY`:** integridade referencial garantindo ausência de registros órfãos
- **3 `UNIQUE`:** unicidade em `cpf` (cliente), `placa` (veículo) e `id_servico` na tabela `ordem_servico` (garantindo a relação `1:1`)
- **`NOT NULL`:** obrigatoriedade nos campos essenciais de cadastro

### Estrutura de Tabelas

```text
Banco Oficina Mecânica
│
├── cliente
├── veiculo (FK -> cliente)
├── mecanico (FK -> mecanico [autorrelacionamento: id_supervisor])
├── servico (FK -> veiculo, mecanico)
├── ordem_servico (FK, UNIQUE -> servico)
├── peca
└── servico_peca (PK/FK -> servico, peca)
```

## Diagramas

### Modelo Conceitual (DER)
![DER Conceitual](docs/der-conceitual.png)

### Modelo Lógico
![Modelo Lógico](docs/modelo-logico.png)

## Estrutura do Projeto

```text
db-oficina-mecanica/
│
├── docs/
│   ├── der-conceitual.png
│   └── modelo-logico.png
│
├── sql/
│   ├── 01_ddl_tabelas.sql
│   ├── 02_dml_inserts.sql
│   └── 03_dql_relatorios.sql
│
└── README.md
```

## Relatórios Implementados

O script de consultas (`03_dql_relatorios.sql`) conta com 9 relatórios voltados para recepção, almoxarifado e gerência:

- Localização de veículos por nome de cliente (`INNER JOIN` + `LIKE`)
- Histórico completo de serviços por cliente e data (`JOIN` entre 4 tabelas)
- Consumo de peças por serviço (`JOIN` pela tabela associativa N:N)
- Quantidade de veículos por cliente (`LEFT JOIN` + `COUNT` + `GROUP BY`)
- Identificação de peças paradas no estoque (`LEFT JOIN` + `IS NULL`)
- Volume de serviços por especialidade de mecânico (`JOIN` + `GROUP BY`)
- Peças com maior saída no estoque (`GROUP BY` + `HAVING`)
- Veículos cadastrados sem nenhum serviço (`Subconsulta` no `WHERE` com `NOT IN`)
- Serviços com mão de obra acima da média (`Subconsulta` no `FROM` com `AVG`)

## Objetivos

Este projeto foi desenvolvido com o objetivo de praticar:

- levantamento de requisitos e definição de regras de negócio;
- criação de modelo conceitual (DER) e modelo lógico relacional;
- aplicação de constraints de integridade (`PK`, `FK`, `UNIQUE` e `NOT NULL`);
- implementação de autorrelacionamento e tabela associativa N:N;
- inserção de dados estratégicos respeitando a ordem de dependências;
- escrita de consultas SQL avançadas para apoio à decisão.

## Conceitos Aplicados

- Modelagem de Dados (Conceitual e Lógica)
- DDL (Data Definition Language)
- DML (Data Manipulation Language)
- DQL (Data Query Language)
- Integridade Referencial e Constraints
- Autorrelacionamento e Relacionamentos 1:1, 1:N e N:N
- Joins (`INNER JOIN` e `LEFT JOIN`)
- Agregações (`COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING`)
- Subconsultas (Subqueries)

## Como Executar o Projeto

1. Clone o repositório:
```bash
git clone https://github.com/J-Guilherme-Duarte/db-oficina-mecanica.git
```

2. Acesse a pasta do projeto:
```bash
cd db-oficina-mecanica
```

3. No **DBeaver** (ou outro cliente PostgreSQL de sua preferência), crie um banco de dados e execute os scripts da pasta `sql/` na seguinte ordem:
   - `01_ddl_tabelas.sql` — Criação das tabelas e constraints
   - `02_dml_inserts.sql` — Inserção dos dados de teste
   - `03_dql_relatorios.sql` — Execução dos 9 relatórios gerenciais

## Equipe

- [Guilherme Duarte](https://github.com/J-Guilherme-Duarte)
- [João Gabriel](https://github.com/joaog139)
- [Carlos](https://github.com/Carlos1630)

