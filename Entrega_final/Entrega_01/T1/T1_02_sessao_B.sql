-- T1 - SESSAO B (o "fiscal": olha de fora o que a A faz)
-- QUERY B (nova), no lab_inscricao. Rodar o SELECT a cada PASSO indicado

-- PASSO 2: A mudou mas nao confirmou -> B ainda ve o nome antigo (Oficina de PostgreSQL)
-- PASSO 4: A deu ROLLBACK -> B continua vendo o nome antigo
-- PASSO 6: A mudou de novo, sem confirmar -> B ainda ve o nome antigo
-- PASSO 8: A deu COMMIT -> agora B ve o nome novo (Oficina - teste COMMIT)
SELECT id_atividade, nome FROM lab_inscricoes.atividades WHERE id_atividade = 1;
