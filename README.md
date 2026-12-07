# Bank Customer Churn — Análise de Retenção e Cancelamento

Projeto de análise de dados desenvolvido para identificar os principais fatores e perfis de clientes associados ao cancelamento (churn) em uma instituição bancária.

## Ferramentas Utilizadas
* **SQL (SQLite):** Exploração inicial, segmentação e validação de métricas.
* **Power Query:** Tratamento de dados e criação de colunas condicionais (faixas etárias e classificação de saldo).
* **DAX & Power BI:** Modelagem de indicadores (KPIs) e construção de dashboard executivo em duas páginas.

## Principais Resultados
* **Base analisada:** 10.000 clientes | **Taxa geral de churn:** 20,37% (2.037 cancelamentos).
* **Idade e Inatividade:** Clientes acima de 50 anos apresentam churn de **44,65%**. Quando combinados à inatividade, a taxa salta para **84,94%** (contra 24,16% entre ativos da mesma faixa).
* **Quantidade de Produtos:** O ponto ótimo de retenção está em **2 produtos** (7,58% de churn), enquanto clientes com **3 ou 4 produtos** atingem **82,71%** e **100%** de cancelamento.
* **Concentração Geográfica:** A **Alemanha** registra **32,44%** de churn — praticamente o dobro da Espanha (16,67%) e da França (16,15%).
* **Perfil Financeiro e Gênero:** Clientes com saldo positivo (24,08%) e do público feminino (25,07%) apresentam maior propensão ao cancelamento.

## Recomendações de Negócio
1. **Campanhas de reengajamento** focadas em clientes inativos acima de 41 anos antes que atinjam o estágio crítico de evasão.
2. **Revisão da oferta de pacotes** para clientes com 3 ou mais produtos, avaliando atritos de tarifas ou adequação de portfólio.
3. **Ações dedicadas de retenção na operação da Alemanha**, investigando concorrência local e qualidade de atendimento.

## Dashboard

### Página 1 — Visão Executiva
![Visão Executiva](images/01_visao_executiva.png)

### Página 2 — Análise Detalhada
![Análise Detalhada](images/02_analise_detalhada.png)
