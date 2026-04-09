--Q1: Revenue by channel
SELECT sales_channel,
       SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

--Q2: Top 10 customers
SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


--Q3: Month-wise profit
WITH revenue AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
expenses_cte AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS expenses
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT r.month,
       r.revenue,
       e.expenses,
       (r.revenue - e.expenses) AS profit,
       CASE 
           WHEN (r.revenue - e.expenses) > 0 THEN 'Profitable'
           ELSE 'Not Profitable'
       END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;


--Q4: Most profitable clinic per city
WITH profit_data AS (
    SELECT c.city, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount),0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime)=2021
    GROUP BY c.city, cs.cid
)
SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profit_data
) t
WHERE rnk = 1;


--Q5: 2nd least profitable clinic per state
WITH profit_data AS (
    SELECT c.state, cs.cid,
           SUM(cs.amount) - IFNULL(SUM(e.amount),0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    WHERE MONTH(cs.datetime) = 9 AND YEAR(cs.datetime)=2021
    GROUP BY c.state, cs.cid
)
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_data
) t
WHERE rnk = 2;