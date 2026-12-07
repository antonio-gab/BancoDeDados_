-- T3 CENARIO 1 (COMMIT) - SESSAO A (aluno 7)
-- QUERY A, no lab_inscricao, depois do T3_00. Rodar um PASSO por vez, alternando com a B (T3_02)

-- PASSO 1: abre a transacao e TRAVA a linha da atividade 1 (FOR UPDATE = pega a "chave")
BEGIN;
SELECT id_atividade, nome, capacidade FROM lab_inscricoes.atividades
WHERE id_atividade = 1 FOR UPDATE;

-- PASSO 3 (depois que a B ficou esperando): so insere SE ainda tiver vaga
-- esperado: INSERT 0 1 (inscreveu)
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade)
SELECT 7, 1
WHERE (SELECT COUNT(*) FROM lab_inscricoes.inscricoes WHERE id_atividade = 1 AND situacao = 'ativa')
    < (SELECT capacidade FROM lab_inscricoes.atividades WHERE id_atividade = 1);

-- PASSO 4: confirma e SOLTA a trava -> a B destrava na hora
COMMIT;

-- PASSO 6: VERIFICACAO -> esperado: so 1 inscrito (aluno 7)
SELECT i.id_inscricao, e.nome AS estudante, a.nome AS atividade, a.capacidade, i.situacao
FROM lab_inscricoes.inscricoes i
JOIN lab_inscricoes.estudante e ON e.id_estudante = i.id_estudante
JOIN lab_inscricoes.atividades a ON a.id_atividade = i.id_atividade
WHERE i.id_atividade = 1 AND i.situacao = 'ativa';
