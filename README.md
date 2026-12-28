# dashboard_financeiro_varejo
Análise financeira de uma rede de varejo fictícia com SQL Server e Power BI
# Dashboard Financeiro: Rede de Varejo

Análise financeira de uma rede fictícia de 5 lojas (2025 e 2026), com SQL Server e Power BI.

> Dados fictícios, criados para este portfólio. As duplicidades foram incluídas de propósito para demonstrar o tratamento.

## Problema de negócio
Identificar quais lojas geram resultado e o que explica a diferença entre elas.

## Etapas
- [x] Criação da base (`sql/00_base.sql`)
- [x] Tratamento de duplicidades (`sql/01_tratamento.sql`)
- [ ] DRE mensal
- [ ] Fluxo de caixa
- [ ] Orçado x realizado
- [ ] Dashboard em Power BI

## Tratamento dos dados
Foram encontrados 15 lançamentos duplicados entre 8.435 registros. A view `vw_lancamento` usa `ROW_NUMBER()` para manter uma linha por documento, resultando em 8.420.

## Como executar
Execute os arquivos da pasta `sql` em ordem numérica no SSMS.

## Autor
Luiz Henrique Figueiredo · [LinkedIn](https://www.linkedin.com/in/luizhenriquesalles)
