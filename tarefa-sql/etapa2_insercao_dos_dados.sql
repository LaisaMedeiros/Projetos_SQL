
-- Inserindo unidades (mantido igual)
INSERT INTO Unidade (codigo, nome) VALUES 
('IC-00', 'Instituto de Computação'),
('EP-01', 'Escola Politécnica'),
('FACC-00', 'Faculdade de Administração e Ciências Contábeis');

-- Inserindo cursos (mantido igual)
INSERT INTO Curso (codigo, nome, codigo_unidade) VALUES
('COMP001', 'Ciência da Computação', 'IC-00'),
('ENG002', 'Engenharia Elétrica', 'EP-01'),
('ADM003', 'Administração', 'FACC-00');

-- Inserindo 10 alunos e professores
INSERT INTO Pessoa (CPF, nome, data_nascimento, email, tipo) VALUES
-- Alunos
('11111111111', 'João Silva', '2000-05-15', 'joao.silva@email.com', 'ALUNO'),
('22222222222', 'Maria Oliveira', '2001-08-22', 'maria.oliveira@email.com', 'ALUNO'),
('33333333333', 'Carlos Souza', '1999-03-10', 'carlos.souza@email.com', 'ALUNO'),
('44444444444', 'Ana Costa', '2002-11-05', 'ana.costa@email.com', 'ALUNO'),
('55555555555', 'Pedro Santos', '2000-07-18', 'pedro.santos@email.com', 'ALUNO'),
('66666666666', 'Luana Mendes', '2001-02-28', 'luana.mendes@email.com', 'ALUNO'),
('77777777777', 'Ricardo Almeida', '1999-09-15', 'ricardo.almeida@email.com', 'ALUNO'),
('88888888888', 'Fernanda Lima', '2000-12-10', 'fernanda.lima@email.com', 'ALUNO'),
('99999999999', 'Bruno Castro', '2001-04-25', 'bruno.castro@email.com', 'ALUNO'),
('10101010101', 'Juliana Rocha', '2002-07-30', 'juliana.rocha@email.com', 'ALUNO'),
-- Professores
('12121212121', 'Alberto Lima', '1970-03-25', 'alberto.lima@email.com', 'PROFESSOR'),
('13131313131', 'Claudia Nogueira', '1982-11-10', 'claudia.nogueira@email.com', 'PROFESSOR'),
('14141414141', 'Daniel Mendes', '1965-07-03', 'daniel.mendes@email.com', 'PROFESSOR'),
('15151515151', 'Erica Rocha', '1990-01-14', 'erica.rocha@email.com', 'PROFESSOR');

-- Vinculando alunos aos cursos
INSERT INTO Alunos (DRE, CPF, codigo_curso) VALUES
('20230001', '11111111111', 'COMP001'),  -- João em Ciência da Computação
('20230002', '22222222222', 'ENG002'),   -- Maria em Engenharia Elétrica
('20230003', '33333333333', 'COMP001'),  -- Carlos em Ciência da Computação
('20230004', '44444444444', 'ADM003'),   -- Ana em Administração
('20230005', '55555555555', 'ENG002'),   -- Pedro em Engenharia Elétrica
('20230006', '66666666666', 'COMP001'),  -- Luana em Ciência da Computação
('20230007', '77777777777', 'ADM003'),   -- Ricardo em Administração
('20230008', '88888888888', 'ENG002'),   -- Fernanda em Engenharia Elétrica
('20230009', '99999999999', 'COMP001'),  -- Bruno em Ciência da Computação
('20230010', '10101010101', 'ADM003');   -- Juliana em Administração

-- Professores (mantido igual)
INSERT INTO Professor (registro, titulacao, CPF) VALUES 
(1001, 'Doutor', '12121212121'),
(1002, 'Mestre', '13131313131'),
(1003, 'Doutor', '14141414141'),
(1004, 'Mestre', '15151515151');

-- Disciplinas (mantido igual)
INSERT INTO Disciplina (codigo, nome) VALUES
('COMP301', 'Algoritmos e Estruturas de Dados II'),
('COMP302', 'Redes de Computadores'),
('ENG401', 'Sistemas de Potência'),
('ADM201', 'Contabilidade Empresarial'),
('ADM301', 'Marketing Estratégico');

-- Turmas para todos os semestres solicitados
INSERT INTO Turma (codigo, ano, horario, semestre, sala, codigo_disciplina, registro_professor) VALUES
-- 2023.1
('T101', 2023, '08:00:00', '2023.1', 'S101', 'COMP301', 1001),
('T102', 2023, '10:00:00', '2023.1', 'S102', 'COMP302', 1003),
('T103', 2023, '14:00:00', '2023.1', 'S201', 'ENG401', 1002),
('T104', 2023, '16:00:00', '2023.1', 'S202', 'ADM201', 1004),
-- 2023.2
('T201', 2023, '08:00:00', '2023.2', 'S103', 'COMP301', 1001),
('T202', 2023, '10:00:00', '2023.2', 'S104', 'ADM301', 1004),
('T203', 2023, '14:00:00', '2023.2', 'S203', 'ENG401', 1002),
-- 2024.1
('T301', 2024, '08:00:00', '2024.1', 'S101', 'COMP302', 1003),
('T302', 2024, '10:00:00', '2024.1', 'S102', 'ADM201', 1004),
('T303', 2024, '14:00:00', '2024.1', 'S201', 'ENG401', 1002),
-- 2024.2
('T401', 2024, '08:00:00', '2024.2', 'S103', 'COMP301', 1001),
('T402', 2024, '10:00:00', '2024.2', 'S104', 'ADM301', 1004);

-- CRIDs para todos os alunos em múltiplos semestres
INSERT INTO CRID (dre_aluno, semestre, data_geracao) VALUES
-- João Silva
('20230001', '2023.1', '2023-03-01'),
('20230001', '2023.2', '2023-08-01'),
('20230001', '2024.1', '2024-03-01'),
-- Maria Oliveira
('20230002', '2023.1', '2023-03-01'),
('20230002', '2024.1', '2024-03-01'),
('20230002', '2024.2', '2024-08-01'),
-- Carlos Souza
('20230003', '2023.1', '2023-03-01'),
('20230003', '2023.2', '2023-08-01'),
-- Ana Costa
('20230004', '2023.1', '2023-03-01'),
('20230004', '2024.1', '2024-03-01'),
-- Pedro Santos
('20230005', '2023.1', '2023-03-01'),
('20230005', '2024.2', '2024-08-01'),
-- Luana Mendes
('20230006', '2023.2', '2023-08-01'),
('20230006', '2024.1', '2024-03-01'),
-- Ricardo Almeida
('20230007', '2023.1', '2023-03-01'),
('20230007', '2024.2', '2024-08-01'),
-- Fernanda Lima
('20230008', '2023.1', '2023-03-01'),
('20230008', '2023.2', '2023-08-01'),
-- Bruno Castro
('20230009', '2024.1', '2024-03-01'),
('20230009', '2024.2', '2024-08-01'),
-- Juliana Rocha
('20230010', '2023.2', '2023-08-01'),
('20230010', '2024.1', '2024-03-01');

-- Matrículas em turmas (pelo menos 2 por CRID)
INSERT INTO CRID_Turma (dre_aluno, semestre, codigo_turma) VALUES
-- João Silva
('20230001', '2023.1', 'T101'), ('20230001', '2023.1', 'T102'),
('20230001', '2023.2', 'T201'), ('20230001', '2023.2', 'T202'),
('20230001', '2024.1', 'T301'),
-- Maria Oliveira
('20230002', '2023.1', 'T103'), ('20230002', '2023.1', 'T104'),
('20230002', '2024.1', 'T302'), ('20230002', '2024.2', 'T401'),
-- Carlos Souza (com reprovações)
('20230003', '2023.1', 'T101'), ('20230003', '2023.1', 'T102'),
('20230003', '2023.2', 'T203'),
-- Ana Costa
('20230004', '2023.1', 'T104'), ('20230004', '2024.1', 'T302'),
-- Pedro Santos
('20230005', '2023.1', 'T103'), ('20230005', '2024.2', 'T402'),
-- Luana Mendes
('20230006', '2023.2', 'T201'), ('20230006', '2024.1', 'T301'),
-- Ricardo Almeida (com reprovações)
('20230007', '2023.1', 'T104'), ('20230007', '2024.2', 'T402'),
-- Fernanda Lima
('20230008', '2023.1', 'T103'), ('20230008', '2023.2', 'T203'),
-- Bruno Castro
('20230009', '2024.1', 'T301'), ('20230009', '2024.2', 'T401'),
-- Juliana Rocha
('20230010', '2023.2', 'T202'), ('20230010', '2024.1', 'T302');

-- Históricos com resultados diversos (aprovados, reprovados e trancados)
INSERT INTO Historico (dre_aluno, semestre, codigo_turma, nota_final, frequencia, resultado) VALUES
-- João Silva (3 aprovados, 1 reprovado)
('20230001', '2023.1', 'T101', 8.5, 90.0, 'APROVADO'),
('20230001', '2023.1', 'T102', 4.0, 70.0, 'REPROVADO'),  -- Reprovado por nota
('20230001', '2023.2', 'T201', 7.0, 85.0, 'APROVADO'),
('20230001', '2023.2', 'T202', 6.5, 80.0, 'APROVADO'),
-- Maria Oliveira (todos aprovados)
('20230002', '2023.1', 'T103', 9.0, 95.0, 'APROVADO'),
('20230002', '2023.1', 'T104', 8.0, 90.0, 'APROVADO'),
-- Carlos Souza (1 aprovado, 1 reprovado por frequência)
('20230003', '2023.1', 'T101', 6.0, 74.0, 'REPROVADO'),  -- Reprovado por frequência
('20230003', '2023.1', 'T102', 5.5, 80.0, 'APROVADO'),
-- Ana Costa (1 aprovado, 1 trancado)
('20230004', '2023.1', 'T104', 8.5, 85.0, 'APROVADO'),
('20230004', '2024.1', 'T302', NULL, NULL, 'TRANCADO'),
-- Pedro Santos (1 aprovado, 1 trancado)
('20230005', '2023.1', 'T103', 7.5, 78.0, 'APROVADO'),
('20230005', '2024.2', 'T402', NULL, NULL, 'TRANCADO'),
-- Luana Mendes (todos aprovados)
('20230006', '2023.2', 'T201', 9.5, 95.0, 'APROVADO'),
('20230006', '2024.1', 'T301', 8.0, 90.0, 'APROVADO'),
-- Ricardo Almeida (1 reprovado, 1 trancado)
('20230007', '2023.1', 'T104', 3.5, 65.0, 'REPROVADO'),  -- Reprovado por nota e frequência
('20230007', '2024.2', 'T402', NULL, NULL, 'TRANCADO'),
-- Fernanda Lima (1 aprovado, 1 reprovado)
('20230008', '2023.1', 'T103', 6.0, 76.0, 'APROVADO'),
('20230008', '2023.2', 'T203', 4.5, 72.0, 'REPROVADO'),  -- Reprovado por nota
-- Bruno Castro (todos aprovados)
('20230009', '2024.1', 'T301', 7.0, 85.0, 'APROVADO'),
('20230009', '2024.2', 'T401', 8.5, 90.0, 'APROVADO'),
-- Juliana Rocha (1 aprovado, 1 reprovado)
('20230010', '2023.2', 'T202', 5.0, 74.0, 'REPROVADO'),  -- Reprovado por nota e frequência
('20230010', '2024.1', 'T302', 6.5, 80.0, 'APROVADO');
