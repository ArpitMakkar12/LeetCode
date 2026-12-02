# Write your MySQL query statement below
SELECT product_id,
    product_name
FROM Product
LEFT JOIN Sales USING (product_id)
GROUP BY product_id, product_name
HAVING MIN(sale_date) BETWEEN '2019-01-01' AND '2019-03-31'
    AND MAX(sale_date) BETWEEN '2019-01-01' AND '2019-03-31';