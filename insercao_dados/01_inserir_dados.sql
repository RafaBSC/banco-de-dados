-- Script para inserir dados
INSERT INTO Pessoa (nome, tipo_pessoa) VALUES
('Ana Oliveira', 'aluno'),
('Bruno Costa', 'aluno'),
('Carlos Lima', 'professor'),
('Daniela Souza', 'professor');

INSERT INTO Turma (nome_turma, ano_letivo) VALUES
('1º Ano A', 2025),
('2º Ano B', 2025);

INSERT INTO Disciplina (nome_disciplina, id_professor) VALUES
('Matemática', 3),
('Português', 4);

INSERT INTO Matricula (id_aluno, id_turma) VALUES
(1, 1),
(2, 1);

INSERT INTO Nota (id_matricula, id_disciplina, nota) VALUES
(1, 1, 8.5),
(1, 2, 7.0),
(2, 1, 9.0),
(2, 2, 6.5);