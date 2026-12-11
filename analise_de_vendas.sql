-- ==========================================
-- PORTFÓLIO SQL - ANÁLISE DE VENDAS
-- ==========================================

-- Q1: Receita total e quantidade de pedidos únicos válidos
SELECT SUM(quantidade * preco) AS receita_total,
       COUNT(DISTINCT fatura) AS total_de_pedido
FROM vendas
WHERE quantidade > 0 AND preco > 0;

-- Q2: Top 10 países por receita total
SELECT pais,
       SUM(quantidade * preco) AS total
FROM vendas
WHERE quantidade > 0 AND preco > 0
GROUP BY pais
ORDER BY total DESC
LIMIT 10;

-- Q3: Top 10 produtos por quantidade de unidades vendidas (com receita gerada)
SELECT codigo_produto,
       descricao,
       SUM(quantidade) AS total_de_unidade,
       SUM(quantidade * preco) AS total_do_dinheiro
FROM vendas
WHERE quantidade > 0 AND preco > 0
GROUP BY codigo_produto, descricao
ORDER BY total_de_unidade DESC
LIMIT 10;

-- Q4: Evolução mensal do faturamento em ordem cronológica
SELECT YEAR(data_fatura) AS ano,
       MONTH(data_fatura) AS mes,
       SUM(quantidade * preco) AS faturamento
FROM vendas
WHERE quantidade > 0 AND preco > 0
GROUP BY ano, mes
ORDER BY ano ASC, mes ASC;

-- Q5: Ticket médio por pedido único válido
SELECT SUM(quantidade * preco) / COUNT(DISTINCT fatura) AS ticket_medio
FROM vendas
WHERE quantidade > 0 AND preco > 0;

-- Q6: Top 10 clientes por receita total gerada (excluindo clientes nulos)
SELECT id_cliente,
       SUM(quantidade * preco) AS total
FROM vendas
WHERE quantidade > 0 AND preco > 0 AND id_cliente IS NOT NULL
GROUP BY id_cliente
ORDER BY total DESC
LIMIT 10;

-- Q7: Top 10 países por quantidade de clientes únicos (excluindo clientes sem ID)
SELECT pais,
       COUNT(DISTINCT id_cliente) AS total_clientes
FROM vendas
WHERE quantidade > 0 AND preco > 0 AND id_cliente <> 0
GROUP BY pais
ORDER BY total_clientes DESC
LIMIT 10;

-- Q8: Top 10 horários do dia com maior volume de pedidos únicos
SELECT HOUR(data_fatura) AS hora,
       COUNT(DISTINCT fatura) AS total_pedidos
FROM vendas
WHERE quantidade > 0 AND preco > 0
GROUP BY hora
ORDER BY hora asc;


-- Q9: Top 10 clientes com mais pedidos (excluindo clientes sem ID)
SELECT id_cliente,
       COUNT(DISTINCT fatura) AS total_pedidos
FROM vendas
WHERE quantidade > 0 AND preco > 0 AND id_cliente <> 0
GROUP BY id_cliente
ORDER BY total_pedidos DESC
LIMIT 10;

select * from vendas;
select id_cliente, DATEDIFF('2011-12-10', MAX(data_fatura)) AS dias_sem_comprar, COUNT(DISTINCT fatura) AS total_pedidos,
       SUM(quantidade * preco) AS total_gasto from vendas where quantidade > 0 and preco > 0  and id_cliente <> 0 group by id_cliente order by dias_sem_comprar

