-- T3 - PREPARACAO (rodar antes de CADA cenario, em qualquer query)
-- na 2a vez aparece o aviso "already exists, skipping" no indice: e normal
-- cancela as inscricoes ativas da atividade 1: a vaga comeca livre
UPDATE lab_inscricoes.inscricoes SET situacao = 'cancelada'
WHERE id_atividade = 1 AND situacao = 'ativa';

-- regra nova: o mesmo aluno nao pode ter 2 inscricoes ATIVAS na mesma atividade (as canceladas nao contam)
CREATE UNIQUE INDEX IF NOT EXISTS uq_inscricao_ativa
ON lab_inscricoes.inscricoes (id_estudante, id_atividade)
WHERE situacao = 'ativa';
