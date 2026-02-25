-- #TOATL REVENUE
SELECT SUM(AMOUNT) AS TOTAL_REVENUE
FROM PAYMENTS;

-- # TOP 5 CUSTOMERS BY SPENDING
SELECT  c.CUST_ID , c.NAME,
    SUM(P.AMOUNT) TOTAL_SPENT
FROM  CUSTOMERS c
JOIN ORDERS O ON c.CUST_ID=O.CUST_ID
JOIN PAYMENTS P ON O.ORDER_ID=P.ORDER_ID
GROUP BY c.CUST_ID, c.NAME
ORDER BY TOTAL_SPENT DESC
LIMIT 5;
-- # best selling products
SELECT PR.PRODUCT_NAME,SUM(OI.QUANTITY) TOTAL_SOLD
FROM ORDER_ITEMS OI
JOIN PRODUCTS PR ON OI.PRODUCT_ID=PR.PRODUCT_ID
GROUP BY PR.PRODUCT_NAME
ORDER BY TOTAL_SOLD DESC;
-- #REPEAT CUSTOMER FIND
SELECT CUST_ID, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS
GROUP BY CUST_ID
HAVING COUNT(ORDER_ID) > 1;
-- #MONTHLY SALES TREND
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(p.amount) AS revenue
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;
-- #Top product per category (window function)
SELECT category, product_name, total_sold
FROM (
    SELECT pr.category,
           pr.product_name,
           SUM(oi.quantity) AS total_sold,
           RANK() OVER (PARTITION BY pr.category ORDER BY SUM(oi.quantity) DESC) rnk
    FROM order_items oi
    JOIN products pr ON oi.product_id = pr.product_id
    GROUP BY pr.category, pr.product_name
) 
WHERE rnk = 1