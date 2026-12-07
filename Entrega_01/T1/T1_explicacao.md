# T1 - Confirmação e cancelamento (COMMIT e ROLLBACK)

**Arquivos:** `T1_01_sessao_A.sql` (faz as mudanças) e `T1_02_sessao_B.sql` (olha de fora). Rodar no banco `lab_inscricao`, alternando os passos entre as duas sessões.

## O que aconteceu

| Passo | Sessão A | Nome que a B vê |
|---|---|---|
| 1-2 | BEGIN + UPDATE para "Oficina - teste ROLLBACK" (A já vê o nome novo) | Oficina de PostgreSQL |
| 3-4 | ROLLBACK (A volta a ver o nome antigo) | Oficina de PostgreSQL |
| 5-6 | BEGIN + UPDATE para "Oficina - teste COMMIT" | Oficina de PostgreSQL |
| 7-8 | COMMIT | **Oficina - teste COMMIT** |

## Explicação

- **Atomicidade:** com ROLLBACK, a transação inteira foi desfeita, como se o UPDATE nunca tivesse existido (tudo ou nada).
- **Durabilidade:** depois do COMMIT, a mudança ficou salva de vez.
- **Isolamento:** enquanto a A não confirmou, a B continuou vendo o nome antigo. A mudança só ficou visível para a outra sessão depois do COMMIT.

**Estado final:** a atividade 1 se chama "Oficina - teste COMMIT".
