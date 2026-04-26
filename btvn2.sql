SELECT p.product_id,
       p.product_name,
       p.price,
       p.stock_quantity,
       c.category_name
FROM Products p
JOIN Categories c 
    ON p.category_id = c.category_id
WHERE c.category_name = 'Nước giải khát'
      AND p.price BETWEEN 10000 AND 50000
      AND p.stock_quantity > 0;
      SELECT *
FROM Users
WHERE full_name LIKE 'Nguyễn%'
      OR address LIKE '%Hà Nội%';
      SELECT o.order_id,
       o.order_date,
       o.status,
       u.full_name
FROM Orders o
JOIN Users u
    ON o.user_id = u.user_id
ORDER BY o.order_date DESC;
SELECT u.full_name,
       o.order_date,
       p.product_name,
       od.quantity,
       od.unit_price
FROM Order_Details od
JOIN Orders o 
    ON od.order_id = o.order_id
JOIN Users u 
    ON o.user_id = u.user_id
JOIN Products p 
    ON od.product_id = p.product_id;
    SELECT u.*
FROM Users u
LEFT JOIN Orders o
    ON u.user_id = o.user_id
WHERE o.order_id IS NULL;