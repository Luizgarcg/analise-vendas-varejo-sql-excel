# Análise de Vendas de Varejo Online (SQL + Excel)

## O problema de negócio
Uma loja online do Reino Unido quer entender **quando vende, quanto perde com cancelamentos e quais clientes estão deixando de comprar**. Este projeto responde isso com SQL (MySQL) e Excel.

## Dados
- Dataset: [Online Retail II (Kaggle)](https://www.kaggle.com/datasets/mashlyn/online-retail-ii-uci)
- 1.067.371 linhas, de dezembro de 2009 a 9 de dezembro de 2011.
- Valores em libras (£).

## Ferramentas
- **MySQL Workbench:** importação e consultas (`analise_de_vendas.sql`)
- **Excel:** tabela dinâmica e gráficos (`analise_varejo.xlsx`)

## Decisões sobre os dados
- Vendas válidas: `quantidade > 0` e `preco > 0`.
- Cancelamentos: faturas que começam com "C" (quantidade negativa), analisados à parte.
- Clientes sem ID: ficaram com `id_cliente = 0` na importação (243.007 linhas). Foram excluídos dos rankings de clientes, mas medidos à parte.
- Dezembro de 2011 tem só 9 dias. Foi excluído dos gráficos mensais para não parecer uma queda de vendas.

## Números gerais
- Receita total (vendas válidas): **£20,97 milhões**
- Faturas válidas: **40.078**
- Ticket médio: **cerca de £523** por fatura
- Clientes identificados: **5.878**
- Clientes sem ID: **cerca de 15,4% da receita** (£3,23 milhões em 3.109 faturas)

## Insights

### 1. O fim do ano concentra as vendas
O faturamento sobe de setembro a novembro nos dois anos. Em 2010, foi de £924 mil (setembro) para £1,47 milhão (novembro). Em 2011, de £1,06 milhão para £1,51 milhão.

<img src="Captura%20de%20tela%202026-12-10%20231545.png" width="700">

### 2. Cancelamentos são frequentes, mas pequenos
Os cancelamentos somam **£1,53 milhão (cerca de 7,3% da receita)** e envolvem 8.292 faturas, o equivalente a cerca de 20,7% do número de faturas válidas. Um cancelamento médio vale cerca de £184, contra £523 de uma fatura média.

<img src="Captura%20de%20tela%202026-12-10%20231447.png" width="700">

### 3. Metade da base comprou nos últimos 90 dias
Dos 5.878 clientes, **2.889 (49%)** compraram nos últimos 90 dias. Outros **1.356 (23%)** estão entre 91 e 360 dias sem comprar.

<img src="Captura%20de%20tela%202026-12-10%20231518.png" width="700">

### Receita por país
O Reino Unido concentra a maior parte da receita, bem acima dos demais países.

<img src="Captura%20de%20tela%202026-12-10%20231504.png" width="700">

## Recomendação (sugestão, não comprovada pelos dados)
Fazer uma campanha de reativação para os clientes entre 91 e 360 dias sem comprar, **antes de setembro**, para que voltem a comprar no período de maior venda do ano.

## Limitações
- O RFM aqui é básico: calcula dias sem comprar, número de pedidos e total gasto por cliente, sem notas nem segmentos.
- Cancelamentos podem se referir a vendas de meses anteriores, então a porcentagem é sobre a receita do período inteiro, e não mês a mês.
- Os motivos dos picos de cancelamento e da faixa de 361 a 450 dias sem comprar não foram investigados.

## Arquivos
- `analise_de_vendas.sql`: todas as consultas
- `analise_varejo.xlsx`: abas RFM, Mensal, Paises, Cancelamentos e TopClientes, com gráficos
