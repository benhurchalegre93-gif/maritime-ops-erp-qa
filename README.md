# maritime-ops-erp-qa

Modelagem SQL, scripts de auditoria de dados e plano de testes funcionais (QA/ERP) aplicados a operações marítimas e suporte a sistemas. Projeto de portfólio voltado para vagas de **Analista de Sistemas Jr.** no setor portuário/marítimo.

## Contexto de negócio
Em operações marítimas e de apoio portuário, falhas de cadastro, inconsistências de datas e divergências entre planilhas e ERP geram retrabalho, atrasos e chamados repetitivos. Este repositório reúne artefatos práticos para auditar dados, apoiar homologação e padronizar o reporte de falhas.

## Estrutura do repositório
- `sql/schema.sql` — Modelagem relacional (`embarcacoes`, `operacoes_atracacao`, `chamados_ti`).
- `sql/seed.sql` — Massa de dados fictícia para simulação e testes.
- `sql/queries.sql` — Consultas para auditoria operacional (paradas sem saída, duplicidades, SLA e volume por módulo).
- `qa-homologacao/plano-de-testes.md` — Casos de teste funcionais (regras de validação, unicidade e obrigatoriedade).
- `qa-homologacao/bug-report-template.md` — Padrão de abertura de bugs com evidências e severidade.
- `scripts/validar_planilha.py` — Script em Python para validar exportações CSV/ERP (IMO vazio, duplicidade e datas invertidas).

## Como testar
1. Em um ambiente SQL (SQLite, PostgreSQL ou DB Fiddle), execute `sql/schema.sql`, depois `sql/seed.sql` e por fim `sql/queries.sql`.
2. Para validar um arquivo CSV localmente:
   ```bash
   python scripts/validar_planilha.py scripts/dados_exemplo.csv
