# T2 - Disputa pela última vaga

**Arquivos:** `T2_00_preparacao.sql` (libera a vaga), `T2_01_sessao_A.sql` (aluno 7) e `T2_02_sessao_B.sql` (aluno 8). Isolamento padrão: READ COMMITTED.

## Sequência

| Passo | Sessão A | Sessão B | Inscrições ativas |
|---|---|---|---|
| 0 | preparação: atividade 1 (capacidade 1) sem inscrição ativa | | 0 |
| 1 | BEGIN + COUNT → 0 | | 0 |
| 2 | | BEGIN + COUNT → 0 | 0 |
| 3 | INSERT (aluno 7) + COMMIT | | 1 |
| 4 | | INSERT (aluno 8) + COMMIT | **2** |
| 5 | verificação: 2 inscritos | | 2 |

**Bloqueios:** nenhum. **Erros:** nenhum. **Resultado:** 2 inscritos numa atividade de 1 vaga.

## Diagnóstico

As duas sessões consultaram a vaga antes de qualquer confirmação e viram 0. A B decidiu com uma contagem que já estava desatualizada no passo 4. Os dois INSERTs criam linhas diferentes, então o banco não vê conflito nem bloqueia ninguém, e nenhuma restrição da tabela limita a quantidade de inscrições (o CHECK só valida o número da capacidade). Conclusão: usar transação não basta para respeitar a capacidade. É preciso serializar a decisão, o que é feito no T3.
