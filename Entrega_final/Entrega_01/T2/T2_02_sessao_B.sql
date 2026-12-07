-- T2 - SESSAO B (aluno 8 tentando a mesma vaga)
-- QUERY B (nova), no lab_inscricao. Rodar um PASSO por vez, alternando com a sessao A (T2_01)

-- PASSO 2: B abre a transacao e olha a vaga ANTES da A confirmar (esperado: 0 -> tambem acha que tem vaga)
BEGIN;
SELECT COUNT(*) AS inscricoes_ativas FROM lab_inscricoes.inscricoes
WHERE id_atividade = 1 AND situacao = 'ativa';

-- PASSO 4: B se inscreve com base no 0 que viu (ja desatualizado) e confirma: sem erro e sem espera
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade) VALUES (8, 1);
COMMIT;
