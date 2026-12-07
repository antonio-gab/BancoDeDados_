-- T3 CENARIO 2 (ROLLBACK) - SESSAO A (aluno 7 que DESISTE)
-- antes: rodar o T3_00 de novo para liberar a vaga
-- QUERY A, no lab_inscricao. Rodar um PASSO por vez, alternando com a B (T3_04)

-- PASSO 1: trava a linha da atividade 1 e se inscreve (esperado: INSERT 0 1)
BEGIN;
SELECT id_atividade, nome, capacidade FROM lab_inscricoes.atividades
WHERE id_atividade = 1 FOR UPDATE;
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade)
SELECT 7, 1
WHERE (SELECT COUNT(*) FROM lab_inscricoes.inscricoes WHERE id_atividade = 1 AND situacao = 'ativa')
    < (SELECT capacidade FROM lab_inscricoes.atividades WHERE id_atividade = 1);

-- PASSO 3 (depois que a B ficou esperando): A desiste -> desfaz a inscricao e SOLTA a trava
ROLLBACK;

-- PASSO 5: VERIFICACAO -> esperado: 1 inscrito, agora o aluno 8 (a B pegou a vaga)
SELECT i.id_inscricao, e.nome AS estudante, a.nome AS atividade, a.capacidade, i.situacao
FROM lab_inscricoes.inscricoes i
JOIN lab_inscricoes.estudante e ON e.id_estudante = i.id_estudante
JOIN lab_inscricoes.atividades a ON a.id_atividade = i.id_atividade
WHERE i.id_atividade = 1 AND i.situacao = 'ativa';
