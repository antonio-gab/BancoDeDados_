# T4 - Síntese técnica

## O problema (T2)

No isolamento padrão do PostgreSQL, o **READ COMMITTED**, cada comando enxerga apenas o que já foi confirmado por outras transações. No T2, as duas sessões contaram as inscrições antes de qualquer COMMIT e as duas viram 0. Como um SELECT comum não bloqueia nada e os dois INSERTs criam linhas diferentes, o banco não percebeu conflito: as duas transações terminaram sem erro e a atividade ficou com 2 inscritos para 1 vaga. Ou seja, a transação garante o tudo-ou-nada de cada sessão (T1), mas sozinha não impede que duas sessões decidam com base na mesma leitura.

## A solução (T3)

O `SELECT ... FOR UPDATE` bloqueia a linha da atividade até o fim da transação. A segunda sessão fica esperando (no T3 ela aparece na pg_stat_activity com `wait_event_type = Lock`) e só continua quando a primeira faz COMMIT ou ROLLBACK. Com isso, a decisão de ocupar a vaga passa a ser feita **uma sessão de cada vez**. Quando a segunda destrava, o próximo comando dela já vê a inscrição confirmada da primeira, e o INSERT condicional (só insere se as ativas forem menores que a capacidade) não insere nada. Se a primeira desiste com ROLLBACK, a trava é liberada sem inscrição e a segunda pega a vaga. O índice único parcial (`uq_inscricao_ativa`) completa a solução, impedindo o mesmo aluno de ter duas inscrições ativas na mesma atividade.

## Consistência

Nos dois cenários do T3 a atividade terminou com exatamente 1 inscrição ativa, respeitando a capacidade. A regra de negócio passou a ser garantida pelo banco, e não pela sorte da ordem dos comandos.

## Limites que permanecem

- **Disciplina:** a proteção só funciona se toda inscrição passar pelo FOR UPDATE. Um INSERT direto, sem a trava, ainda poderia passar da capacidade.
- **Espera:** as sessões ficam em fila na mesma atividade. Com muitos acessos simultâneos, isso deixa o sistema mais lento.
- **Deadlock:** se duas transações travarem linhas diferentes em ordem invertida, uma espera a outra para sempre, e o PostgreSQL cancela uma delas.
- **Transação esquecida aberta:** uma sessão que trava a linha e não termina (idle in transaction) segura todas as outras.
- **Alternativa:** o nível SERIALIZABLE também evitaria o problema, mas cancelando uma das transações com erro, o que exige que a aplicação tente de novo.
