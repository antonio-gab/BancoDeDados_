-- T1 - SESSAO A (faz as mudancas)
-- precisa do banco lab_inscricao montado com o A1 (Entrega_02/A1)
-- QUERY A, no lab_inscricao. Rodar um PASSO por vez, alternando com a sessao B (T1_02)

-- PASSO 1 (teste ROLLBACK): abre a transacao e muda o nome da atividade 1
BEGIN;
UPDATE lab_inscricoes.atividades SET nome = 'Oficina - teste ROLLBACK' WHERE id_atividade = 1;
SELECT id_atividade, nome FROM lab_inscricoes.atividades WHERE id_atividade = 1;   -- A ja ve o nome novo (rascunho)

-- PASSO 3: desfaz tudo desde o BEGIN (ATOMICIDADE: tudo ou nada)
ROLLBACK;
SELECT id_atividade, nome FROM lab_inscricoes.atividades WHERE id_atividade = 1;   -- voltou: Oficina de PostgreSQL

-- PASSO 5 (teste COMMIT): nova transacao, muda o nome de novo
BEGIN;
UPDATE lab_inscricoes.atividades SET nome = 'Oficina - teste COMMIT' WHERE id_atividade = 1;
SELECT id_atividade, nome FROM lab_inscricoes.atividades WHERE id_atividade = 1;   -- A ve o nome novo

-- PASSO 7: confirma e salva de vez (DURABILIDADE)
COMMIT;
