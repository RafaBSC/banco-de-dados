-- SELECTs de exemplo
SELECT * FROM Pessoa WHERE tipo_pessoa = 'aluno';

SELECT d.nome_disciplina, p.nome AS professor
FROM Disciplina d
JOIN Pessoa p ON d.id_professor = p.id_pessoa;

SELECT pe.nome AS aluno, t.nome_turma, d.nome_disciplina, n.nota
FROM Nota n
JOIN Matricula m ON n.id_matricula = m.id_matricula
JOIN Pessoa pe ON m.id_aluno = pe.id_pessoa
JOIN Turma t ON m.id_turma = t.id_turma
JOIN Disciplina d ON n.id_disciplina = d.id_disciplina;

UPDATE Nota
SET nota = 9.5
WHERE id_nota = 1;

SELECT pe.nome AS aluno, AVG(n.nota) AS media
FROM Nota n
JOIN Matricula m ON n.id_matricula = m.id_matricula
JOIN Pessoa pe ON m.id_aluno = pe.id_pessoa
GROUP BY pe.nome
HAVING media < 7;