-- 1 insert clinte
INSERT INTO cliente (id_cliente, nome, cpf, telefone) VALUES
(1, 'João Carlos Ferreira', '123.456.789-01', '(84) 99911-1001'),
(2, 'João Pedro Almeida', '123.456.789-02', '(84) 99911-1002'),
(3, 'João Victor Nogueira', '123.456.789-03', '(84) 99911-1003'),
(4, 'João Lucas Oliveira', '123.456.789-04', '(84) 99911-1004'),
(5, 'Maria das Graças Rocha', '123.456.789-05', '(84) 99911-1005'),
(6, 'Maria Eduarda Pereira', '123.456.789-06', '(84) 99911-1006'),
(7, 'Maria Clara Souza', '123.456.789-07', '(84) 99911-1007'),
(8, 'Thiago Henrique Freire', '123.456.789-08', '(84) 99911-1008'),
(9, 'Carlos Alberto Dias', '123.456.789-09', '(84) 99911-1009'),
(10, 'Rafael Teixeira Pinto', '123.456.789-10', '(84) 99911-1010');

-- 2 insert veiculo
INSERT INTO veiculo (id_veiculo, placa, modelo, ano, id_dono) VALUES
(1, 'ABC-1001', 'Honda Civic', 2020, 1),
(2, 'ABC-1002', 'Toyota Corolla', 2021, 2),
(3, 'ABC-1003', 'Fiat Argo', 2022, 3),
(4, 'ABC-1004', 'Chevrolet Onix', 2019, 4),
(5, 'ABC-1005', 'Volkswagen Polo', 2023, 5),
(6, 'ABC-1006', 'Hyundai HB20', 2018, 6),
(7, 'ABC-1007', 'Jeep Compass', 2021, 7),
(8, 'ABC-1008', 'Bugatti La Voiture Noire', 2019, 8),
(9, 'ABC-1009', 'Ford Ka', 2017, 1),
(10, 'ABC-1010', 'Nissan Kicks', 2022, 5);

-- 3 insert mecanico
INSERT INTO mecanico (id_mecanico, nome, especialidade, id_supervisor) VALUES
(1, 'Carlos Roberto Mendes', 'Motor e Lubrificação', NULL),
(2, 'Sérgio Luiz Barbosa', 'Freios e Suspensão', NULL),
(3, 'Antônio Carlos Silva', 'Elétrica e Ignição', NULL),
(4, 'Carlos Eduardo Lima', 'Motor e Lubrificação', 1),
(5, 'Diego Luiz Costa', 'Motor e Lubrificação', 1),
(6, 'Gustavo Moreira Rocha', 'Freios e Suspensão', 2),
(7, 'Bruno Carvalho Dias', 'Freios e Suspensão', 2),
(8, 'Tiago Ribeiro Santos', 'Elétrica e Ignição', 3),
(9, 'Felipe Araújo Souza', 'Elétrica e Ignição', 3),
(10, 'André Luiz Monteiro', 'Arrefecimento e Revisão', 1);

-- 4 inser peca
INSERT INTO peca (id_peca, nome, preco, quantidade) VALUES
(1, 'Filtro de Óleo', 45, 30),
(2, 'Óleo Sintético 5W30 (Litro)', 55, 60),
(3, 'Filtro de Ar do Motor', 50, 25),
(4, 'Pastilha de Freio Dianteira', 120, 15),
(5, 'Disco de Freio Ventilado', 240, 10),
(6, 'Amortecedor Dianteiro', 380, 8),
(7, 'Vela de Ignição', 35, 40),
(8, 'Kit Correia Dentada', 190, 12),
(9, 'Bateria Automotiva 60Ah', 420, 6),
(10, 'Radiador de Água', 480, 4);

-- 5 insert servicos
INSERT INTO servico (id_servico, preco, descricao, id_veiculo, id_mecanico) VALUES
(1, 120, 'Troca de óleo e filtros', 1, 1),
(2, 280, 'Substituição de pastilhas e discos de freio', 2, 2),
(3, 450, 'Troca do kit de correia dentada', 3, 1),
(4, 180, 'Revisão de ignição e troca de velas', 4, 3),
(5, 520, 'Troca de amortecedores dianteiros', 5, 6),
(6, 120, 'Troca de óleo e filtros', 6, 4),
(7, 260, 'Revisão completa de freios', 7, 7),
(8, 160, 'Limpeza e revisão do sistema de ignição', 8, 8),
(9, 420, 'Manutenção preventiva do motor', 9, 5),
(10, 100, 'Alinhamento, balanceamento e inspeção', 1, 10);

-- 6 insert ordem_servico
INSERT INTO ordem_servico (id_os, data_abertura, data_conclusao, status, id_servico) VALUES
(1, '2026-11-03', '2026-11-03', 'Concluída', 1),
(2, '2026-11-07', '2026-11-08', 'Concluída', 2),
(3, '2026-11-12', '2026-11-14', 'Concluída', 3),
(4, '2026-11-18', '2026-11-18', 'Concluída', 4),
(5, '2026-11-24', '2026-11-26', 'Concluída', 5),
(6, '2026-12-01', '2026-12-01', 'Concluída', 6),
(7, '2026-12-04', '2026-12-05', 'Concluída', 7),
(8, '2026-12-05', NULL, 'Em andamento', 8),
(9, '2026-12-10', NULL, 'Em andamento', 9),
(10, '2026-12-11', NULL, 'Aguardando peça', 10);

-- 7 insert servico_peca
INSERT INTO servico_peca (id_servico, id_peca, quantidade, preco_cobrado) VALUES
(1, 1, 1, 50),
(1, 2, 4, 60),
(1, 3, 1, 55),
(2, 4, 2, 135),
(2, 5, 2, 260),
(3, 8, 1, 210),
(3, 1, 1, 50),
(3, 2, 4, 60),
(4, 7, 4, 40),
(4, 3, 1, 55),
(5, 6, 2, 410),
(5, 4, 1, 135),
(6, 1, 1, 50),
(6, 2, 4, 60),
(6, 3, 1, 55),
(7, 4, 2, 135),
(7, 5, 2, 260),
(8, 7, 4, 40),
(9, 8, 1, 210),
(9, 1, 1, 50);