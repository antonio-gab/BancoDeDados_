-- T3 - TESTE DE INSCRICAO DUPLICADA (qualquer query, depois do T3_00)
-- o aluno 2 ja tem inscricao ATIVA na atividade 2 (veio do A1)
-- tenta inscrever ele de novo -> esperado: ERRO duplicate key ... uq_inscricao_ativa
INSERT INTO lab_inscricoes.inscricoes (id_estudante, id_atividade) VALUES (2, 2);
