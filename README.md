# Bank Customer Churn — Análise de Retenção e Cancelamento

Projeto de análise de dados desenvolvido para identificar os principais fatores e perfis de clientes associados ao cancelamento (churn) em uma instituição bancária.

## Ferramentas Utilizadas

- **SQL (SQLite):** Exploração inicial, segmentação e validação de métricas.
- **Power Query:** Tratamento de dados e criação de colunas condicionais (faixas etárias e classificação de saldo).
- **DAX & Power BI:** Modelagem de indicadores (KPIs) e construção de dashboard executivo em duas páginas.

## Principais Resultados

- **Base analisada:** 10.000 clientes | **Taxa geral de churn:** 20,37% (2.037 cancelamentos).
- **Idade e Inatividade:** Clientes acima de 50 anos apresentam churn de **44,65%**. Quando combinados à inatividade, a taxa chega a **84,94%**, contra 24,16% entre clientes ativos da mesma faixa etária.
- **Quantidade de Produtos:** A menor taxa de churn observada ocorre entre clientes com **2 produtos (7,58%)**, enquanto clientes com **3 ou 4 produtos** apresentam taxas de **82,71%** e **100%**, respectivamente.
- **Concentração Geográfica:** A **Alemanha** registra **32,44%** de churn — praticamente o dobro da Espanha (16,67%) e da França (16,15%).
- **Perfil Financeiro e Gênero:** Clientes com saldo positivo (24,08%) e clientes do gênero feminino (25,07%) apresentam taxas de churn superiores às dos respectivos grupos de comparação.

## Recomendações de Negócio

As recomendações abaixo são hipóteses de ações estratégicas baseadas nos padrões identificados na análise e devem ser investigadas antes de sua implementação.

1. **Campanhas de reengajamento:** Focar em clientes inativos acima de 41 anos, buscando identificar fatores associados ao maior índice de cancelamento.
2. **Revisão da oferta de pacotes:** Investigar a experiência de clientes com 3 ou mais produtos, avaliando possíveis atritos relacionados a tarifas ou adequação do portfólio.
3. **Ações de retenção na Alemanha:** Investigar possíveis diferenças na concorrência local, qualidade do atendimento e experiência dos clientes.

## Dashboard

### Página 1 — Visão Executiva

![Visão Executiva](images/01_visao_executiva.png)

### Página 2 — Análise Detalhada

![Análise Detalhada](images/02_analise_detalhada.png)
