# Projeto Avaliativo: a última vaga | PostgreSQL

Banco de Dados II - UniCEUB

## Integrantes

- Antônio Gabriel / RA: 22602144
- Augusto Gonçalves Freitas Cordeiro / RA: 22607585
- Lucas Cerqueira / RA: 22600698
- Thiago Almeida Bastos / RA: 22604911

## Sobre o projeto

Banco de laboratório para inscrições em oficinas. A parte de administração (A1 a A4) monta e cuida do banco, e a parte de transações (T1 a T4) investiga o problema da última vaga: uma oficina com 1 vaga e dois alunos tentando se inscrever ao mesmo tempo.

## Ambiente

- PostgreSQL 18 e pgAdmin 4, em ambiente local, com o usuário postgres
- Banco: `lab_inscricao`
- Schema: `lab_inscricoes`
- Tabelas: `estudante`, `atividades` e `inscricoes`

Cada Query Tool do pgAdmin é uma sessão separada. Nos testes com duas sessões, abra uma Query para a sessão A e outra para a sessão B e rode **um PASSO por vez**, alternando entre elas como está escrito nos comentários de cada arquivo.

## Organização das pastas

- Entrega_01/ -> T1 e T2
- Entrega_02/ -> A1, A2, A3 e A4
- Entrega_final/ -> banco (00_banco), T2, T3, T4 e o relatório final

Cada pasta tem os scripts numerados na ordem em que rodam, um arquivo de explicação e a pasta `evidencias/` com os prints.

## Como rodar

Antes de tudo, conectado no banco postgres: `CREATE DATABASE lab_inscricao;`

Tudo abaixo roda no banco **lab_inscricao**. Para o T2 e o T3, monte o banco com o `00_banco` (A1) antes.

**A1**

1. Query 1: `A1_01_estrutura.sql` -> `A1_02_dados.sql`
2. Query 2 (nova): `A1_03_teste_consulta.sql`

**A2**

1. Query 1: `A2_01_permissoes.sql`
2. Query 2 (nova): `A2_02_conferencia_adm.sql`
3. Query 3 (nova): `A2_03_testes_rl_consulta.sql`, um comando por vez

**A3**

1. Query 1: `A3_01_contagem_antes.sql`
2. pgAdmin: Backup do lab_inscricao
3. Query 1: `A3_02_delete_acidental.sql`
4. pgAdmin: criar lab_inscricaoTeste -> Restore do backup
5. Query 1 (lab_inscricao) e Query 2 (lab_inscricaoTeste): `A3_03_comparacao.sql`

**A4**

1. Query 1: `A4_01_sessao_A.sql`
2. Query 2 (nova): `A4_02_sessao_B.sql`

**T1**

1. Query A: `T1_01_sessao_A.sql`
2. Query B (nova): `T1_02_sessao_B.sql`
3. Ordem: PASSO 1 a 8, alternando A e B

**T2**

1. Query 1: `T2_00_preparacao.sql`
2. Query A: `T2_01_sessao_A.sql` e Query B (nova): `T2_02_sessao_B.sql`
3. Ordem: PASSO 1 a 5, alternando A e B

**T3**

1. Query 1: `T3_00_preparacao.sql`
2. Cenário COMMIT: Query A `T3_01_sessao_A_commit.sql` e Query B `T3_02_sessao_B_commit.sql`. Enquanto a B está esperando, uma terceira Query pode rodar `T3_06_ver_bloqueio.sql` para ver o bloqueio
3. Rodar o `T3_00_preparacao.sql` de novo
4. Cenário ROLLBACK: Query A `T3_03_sessao_A_rollback.sql` e Query B `T3_04_sessao_B_rollback.sql`
5. Teste do duplicado: `T3_05_teste_duplicado.sql` (esperado: erro de chave duplicada)

## A1 - Preparação e organização

Schema `lab_inscricoes` com 3 tabelas (estudante, atividades e inscricoes), com PRIMARY KEY, FOREIGN KEY, CHECK e NOT NULL.

Detalhes em `A1_explicacao.md`.

## A2 - Controle de acesso

3 perfis: rl_administrador (pode tudo), rl_operador (vê alunos e atividades e faz inscrições) e rl_consulta (só leitura).

Teste: o rl_consulta consegue fazer SELECT, mas o INSERT é negado.

## A3 - Backup e restauração

**Backup (pg_dump):** É o procedimento preventivo de extrair uma cópia da estrutura (esquemas, tabelas, restrições) e dos dados de um banco de dados em um determinado instante.

**Restauração (pg_restore):** É o processo inverso de recuperação, no qual o arquivo de backup gerado anteriormente é lido e importado para um banco de dados de destino.

Os perfis (roles) não vão no backup, porque são do servidor. Para recriar, rode o `A2_01_permissoes.sql` de novo.

Sequência completa em `A3_sequencia.txt`.

## A4 - Observação das sessões

Consulta em pg_stat_activity com uma e com duas sessões.

Resultados e interpretação em `A4_explicacao.md`.

## T1 - COMMIT e ROLLBACK

A sessão A muda o nome da atividade 1 dentro de uma transação e a sessão B olha de fora. Com ROLLBACK a mudança some, e com COMMIT a B só vê o nome novo depois da confirmação.

Detalhes em `T1_explicacao.md`.

## T2 - A disputa pela última vaga

No READ COMMITTED, as duas sessões contam as inscrições antes de qualquer COMMIT, as duas veem 0 e as duas se inscrevem. Resultado: 2 inscritos numa vaga de 1.

Detalhes em `T2_explicacao.md`.

## T3 - A solução

Cada sessão trava a linha da atividade com `SELECT ... FOR UPDATE` e só insere se ainda tiver vaga. A segunda sessão fica esperando a primeira terminar. Com COMMIT, a segunda não insere (INSERT 0 0). Com ROLLBACK, a segunda pega a vaga. Nos dois casos fica 1 inscrito. O índice único `uq_inscricao_ativa` impede o mesmo aluno de ter duas inscrições ativas na mesma atividade.

Detalhes em `T3_explicacao.md`.

## T4 - Síntese

Explica por que o problema acontece, por que a solução funciona e quais limites ela ainda tem.

Texto em `T4_sintese.md`.

## Relatório final

`Relatorio_final.pdf`, dentro da Entrega_final: objetivo, método, resultados, interpretação, dificuldades e uso de IA.

## Privilégios administrativos e adaptações

**Procedimentos dependentes de superusuário (postgres):** criação de bancos, criação de usuários/roles (A2), backup de roles globais (A3) e visualização completa das sessões de outros usuários na pg_stat_activity (A4).

**Adaptações realizadas:**

- Os testes foram executados em ambiente local (PostgreSQL 18 / pgAdmin 4), utilizando o perfil administrativo postgres.
- Os perfis foram testados com SET ROLE, sem criar usuários com senha.
- O backup e a restauração foram feitos pela interface do pgAdmin (Backup/Restore), que usa o pg_dump e o pg_restore.

**BACKUP:**

& "C:\Program Files\PostgreSQL\18\bin\pg_dump.exe" -h localhost -p 5432 -U postgres -d lab_inscricao -F c -f backupTrabalhoBD.dump


**RESTORE:**

 & "C:\Program Files\PostgreSQL\18\bin\pg_restore.exe" -h localhost -p 5432 -U postgres -d lab_inscricaoTeste -v --clean --if-exists --no--owner  backupTrabalhoBD.dump ls