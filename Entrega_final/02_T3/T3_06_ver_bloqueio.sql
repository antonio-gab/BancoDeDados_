-- T3 - VER O BLOQUEIO DE FORA (opcional, mostra a espera da B)
-- QUERY C (nova), no lab_inscricao. Rodar enquanto a B esta ESPERANDO no passo 2
-- esperado: A = idle in transaction (segurando a trava) | B = active, wait_event_type = Lock (esperando a trava)
SELECT pid, state, wait_event_type, wait_event, left(query, 50) AS ultimo_comando
FROM pg_stat_activity
WHERE datname = current_database() AND pid <> pg_backend_pid();
