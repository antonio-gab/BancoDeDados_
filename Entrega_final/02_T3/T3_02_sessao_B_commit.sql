-- T3 CENARIO 1 (COMMIT) - SESSAO B (aluno 8)
-- QUERY B (nova), no lab_inscricao. Rodar um PASSO por vez, alternando com a A (T3_01)

-- PASSO 2: tenta travar a mesma linha -> FICA ESPERANDO (rodando sem resposta) ate a A dar COMMIT
BEGIN;
SELECT id_atividade, nome, capacidade FROM lab_inscricoes.atividades
WHERE id_atividade = 1 FOR UPDATE;

-- PASSO 5 (depois que destravou): confere de novo e so insere SE tiver vaga
-- esperado: INSERT 0 0 (nao inscreveu: a A ja pegou a vaga)
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade)
SELECT 8, 1
WHERE (SELECT COUNT(*) FROM lab_inscricoes.inscricoes WHERE id_atividade = 1 AND situacao = 'ativa')
    < (SELECT capacidade FROM lab_inscricoes.atividades WHERE id_atividade = 1);
COMMIT;
