-- T3 CENARIO 2 (ROLLBACK) - SESSAO B (aluno 8)
-- QUERY B (nova), no lab_inscricao. Rodar um PASSO por vez, alternando com a A (T3_03)

-- PASSO 2: tenta travar a mesma linha -> FICA ESPERANDO ate a A terminar
BEGIN;
SELECT id_atividade, nome, capacidade FROM lab_inscricoes.atividades
WHERE id_atividade = 1 FOR UPDATE;

-- PASSO 4 (depois do ROLLBACK da A): destravou, a vaga voltou -> esperado: INSERT 0 1 (inscreveu)
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade)
SELECT 8, 1
WHERE (SELECT COUNT(*) FROM lab_inscricoes.inscricoes WHERE id_atividade = 1 AND situacao = 'ativa')
    < (SELECT capacidade FROM lab_inscricoes.atividades WHERE id_atividade = 1);
COMMIT;
