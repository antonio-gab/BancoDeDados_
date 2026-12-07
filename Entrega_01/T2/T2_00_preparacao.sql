-- T2 - PREPARACAO (rodar uma vez antes, em qualquer query)
-- precisa do banco lab_inscricao montado com o A1 (Entrega_02/A1)
-- cancela as inscricoes ativas da atividade 1: a vaga comeca livre
UPDATE lab_inscricoes.inscricoes SET situacao = 'cancelada'
WHERE id_atividade = 1 AND situacao = 'ativa';

-- confere: isolamento padrao (read committed) e capacidade 1
SHOW transaction_isolation;
SELECT id_atividade, nome, capacidade FROM lab_inscricoes.atividades WHERE id_atividade = 1;
