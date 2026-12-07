# T3 - Solução concorrente e validação

**Mecanismo escolhido:** bloqueio da linha da atividade com `SELECT ... FOR UPDATE` + inscrição condicional (só insere se ainda houver vaga) + índice único para impedir inscrição duplicada do mesmo aluno.

**Arquivos:**
- `T3_00_preparacao.sql`: libera a vaga e cria o índice `uq_inscricao_ativa`
- `T3_01` + `T3_02`: cenário 1 (a A confirma)
- `T3_03` + `T3_04`: cenário 2 (a A desiste com ROLLBACK)
- `T3_05_teste_duplicado.sql`: o mesmo aluno tentando 2 inscrições ativas
- `T3_06_ver_bloqueio.sql`: mostra de fora a sessão B esperando

## Cenário 1: COMMIT

| Passo | Sessão A (aluno 7) | Sessão B (aluno 8) |
|---|---|---|
| 1 | BEGIN + FOR UPDATE na atividade 1 (trava a linha) | |
| 2 | | BEGIN + FOR UPDATE → **fica esperando** (Lock) |
| 3 | INSERT condicional → INSERT 0 1 | (esperando) |
| 4 | COMMIT (solta a trava) | destrava |
| 5 | | INSERT condicional → **INSERT 0 0** + COMMIT |
| 6 | verificação: **1 inscrito** (aluno 7) | |

## Cenário 2: ROLLBACK

| Passo | Sessão A (aluno 7) | Sessão B (aluno 8) |
|---|---|---|
| 1 | BEGIN + FOR UPDATE + INSERT condicional → INSERT 0 1 | |
| 2 | | BEGIN + FOR UPDATE → **fica esperando** |
| 3 | ROLLBACK (desfaz a inscrição e solta a trava) | destrava |
| 4 | | INSERT condicional → **INSERT 0 1** + COMMIT |
| 5 | verificação: **1 inscrito** (aluno 8) | |

## Inscrição duplicada

Inscrever o aluno 2 de novo na atividade 2 (onde ele já está ativo) dá erro: `duplicate key value violates unique constraint "uq_inscricao_ativa"`. O índice vale só para inscrições ativas, então um aluno que cancelou pode se inscrever de novo.

## Por que funciona

O FOR UPDATE faz as sessões decidirem **uma de cada vez**: quem chega depois espera a primeira terminar. Quando a B destrava, o próximo comando dela já enxerga o que a A confirmou (READ COMMITTED), então a contagem está correta e o INSERT condicional não passa da capacidade. Se a A desiste, a trava é liberada sem inscrição, e a B fica com a vaga.
