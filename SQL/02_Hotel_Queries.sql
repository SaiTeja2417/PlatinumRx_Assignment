--Q1: Last booked room per user
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM bookings
) t
WHERE rn = 1;

--Q2: Total billing in Nov 2021
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE MONTH(b.booking_date) = 11 AND YEAR(b.booking_date) = 2021
GROUP BY bc.booking_id;

--Bills > 1000 in Oct 2021

SELECT bill_id,
       SUM(item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bill_date) = 10 AND YEAR(bill_date) = 2021
GROUP BY bill_id
HAVING bill_amount > 1000;


--Q4: Most & Least ordered item per month
WITH item_counts AS (
    SELECT 
        MONTH(bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_name
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS most_rank,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS least_rank
    FROM item_counts
)
SELECT * FROM ranked
WHERE most_rank = 1 OR least_rank = 1;


--2nd highest bill per month
WITH bills AS (
    SELECT 
        MONTH(bill_date) AS month,
        bill_id,
        SUM(item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bill_date) = 2021
    GROUP BY MONTH(bill_date), bill_id
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rnk
    FROM bills
)
SELECT * FROM ranked
WHERE rnk = 2;