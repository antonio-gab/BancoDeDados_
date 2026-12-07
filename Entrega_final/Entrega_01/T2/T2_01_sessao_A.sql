-- T2 - SESSAO A (aluno 7 tentando a vaga)
-- QUERY A, no lab_inscricao. Rodar um PASSO por vez, alternando com a sessao B (T2_02)

-- PASSO 1: A abre a transacao e olha a vaga (esperado: 0 -> "tem vaga")
BEGIN;
SELECT COUNT(*) AS inscricoes_ativas FROM lab_inscricoes.inscricoes
WHERE id_atividade = 1 AND situacao = 'ativa';

-- PASSO 3: A se inscreve e confirma
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade) VALUES (7, 1);
COMMIT;

-- PASSO 5: VERIFICACAO (depois do passo 4 da B) -> esperado: 2 inscritos numa vaga de 1
SELECT i.id_inscricao, e.nome AS estudante, a.nome AS atividade, a.capacidade, i.situacao
FROM lab_inscricoes.inscricoes i
JOIN lab_inscricoes.estudante e ON e.id_estudante = i.id_estudante
JOIN lab_inscricoes.atividades a ON a.id_atividade = i.id_atividade
WHERE i.id_atividade = 1 AND i.situacao = 'ativa';
