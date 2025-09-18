--- Visualizando as tabelas antes das consultas 
SELECT * FROM Pessoa;
SELECT * FROM Alunos;
SELECT * FROM Curso;
SELECT * FROM Unidade;
SELECT * FROM Professor; 
SELECT * FROM Disciplina;
SELECT * FROM Turma;
SELECT * FROM CRID;
SELECT * FROM CRID_Turma;
SELECT * FROM Historico; 

-- CONSULTA 1
SELECT 
	p.nome AS nome_aluno,       -- Pega o nome da tabela Pessoa e dá o apelido "nome_aluno"
    c.nome AS nome_curso,       -- Pega o nome da tabela Curso e dá o apelido "nome_curso"
    u.nome AS unidade           -- Pega o nome da tabela Unidade e dá o apelido "unidade"

-- Começa da tabela Alunos (tabela principal para esta consulta)
FROM Alunos a  -- "a" é um apelido (alias) para a tabela Alunos

-- Primeiro JOIN: conecta com a tabela Pessoa para pegar o nome completo do aluno
JOIN Pessoa p ON a.CPF = p.CPF  -- Liga onde o CPF em Alunos é igual ao CPF em Pessoa

-- Segundo JOIN: conecta com a tabela Curso para saber qual curso o aluno faz
JOIN Curso c ON a.codigo_curso = c.codigo  -- Liga onde o código do curso em Alunos é igual ao código em Curso

-- Terceiro JOIN: conecta com a tabela Unidade para saber a qual unidade pertence o curso
JOIN Unidade u ON c.codigo_unidade = u.codigo  -- Liga onde o código da unidade em Curso é igual ao código em Unidade

-- Ordena o resultado final pelo nome do aluno em ordem alfabética
ORDER BY p.nome;

-- CONSULTA 2
SELECT 
 	codigo AS codigo_turma, -- Muda o nome da coluna
    sala,
    horario
FROM Turma 
WHERE semestre = '2024.2' 
ORDER BY horario, codigo;

-- CONSULTA 3
SELECT 
  p.nome AS nome_professor,
  COUNT(t.codigo) AS quantidade_turmas
FROM Professor pr
JOIN Pessoa p ON pr.CPF = p.CPF
LEFT JOIN Turma t ON pr.registro = t.registro_professor
GROUP BY pr.registro, p.nome
ORDER BY quantidade_turmas DESC, p.nome;

 -- CONSULTA 4
SELECT DISTINCT
    p.nome AS nome_aluno,
    a.DRE,
    c.nome AS curso,
    h.semestre,
    d.nome AS disciplina_reprovada,
    h.nota_final,
    h.frequencia
FROM Historico h
JOIN Alunos a ON h.dre_aluno = a.DRE
JOIN Pessoa p ON a.CPF = p.CPF
JOIN Curso c ON a.codigo_curso = c.codigo
JOIN Turma t ON h.codigo_turma = t.codigo
JOIN Disciplina d ON t.codigo_disciplina = d.codigo
WHERE h.resultado = 'REPROVADO'
ORDER BY p.nome, h.semestre;

-- CONSULTA 5
SELECT 
    p.nome AS nome_aluno,
    d.nome AS disciplina,
    prof_pessoa.nome AS nome_professor,
    h.nota_final
FROM Historico h
JOIN Alunos a ON h.dre_aluno = a.DRE
JOIN Pessoa p ON a.CPF = p.CPF
JOIN Turma t ON h.codigo_turma = t.codigo
JOIN Disciplina d ON t.codigo_disciplina = d.codigo
JOIN Professor prof ON t.registro_professor = prof.registro
JOIN Pessoa prof_pessoa ON prof.CPF = prof_pessoa.CPF
WHERE h.semestre = '2023.1'
ORDER BY p.nome, d.nome;