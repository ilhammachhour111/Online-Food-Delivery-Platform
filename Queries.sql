-- Q1. Order overview (4-table JOIN)
SELECT o.order_id, p.full_name AS customer, r.name AS restaurant,
       a.city, o.order_date, o.status, o.total_amount
FROM orders o
JOIN customer c ON c.person_id = o.customer_id
JOIN person p ON p.person_id = c.person_id
JOIN restaurant r ON r.restaurant_id = o.restaurant_id
JOIN address a ON a.address_id = o.address_id
ORDER BY o.order_date DESC;

-- Q2. Revenue per restaurant (paid payments only): SUM, COUNT, AVG, ROUND
SELECT r.name, COUNT(DISTINCT o.order_id) AS paid_orders,
       SUM(pay.amount) AS revenue,
       ROUND(AVG(pay.amount), 2) AS avg_payment
FROM restaurant r
JOIN orders o ON o.restaurant_id = r.restaurant_id
JOIN payment pay ON pay.order_id = o.order_id
WHERE pay.payment_status = 'Paid'
GROUP BY r.name
ORDER BY revenue DESC;

-- Q3. Customers who spent more than 25 in total: GROUP BY + HAVING
SELECT p.full_name, COUNT(o.order_id) AS orders, SUM(o.total_amount) AS total_spent
FROM orders o
JOIN person p ON p.person_id = o.customer_id
WHERE o.status <> 'Cancelled'
GROUP BY p.full_name
HAVING SUM(o.total_amount) > 25
ORDER BY total_spent DESC;

-- Q4. Top 5 best-selling foods by quantity
SELECT f.name AS food, r.name AS restaurant,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS sales_value
FROM order_item oi
JOIN food f ON f.food_id = oi.food_id
JOIN restaurant r ON r.restaurant_id = f.restaurant_id
JOIN orders o ON o.order_id = oi.order_id AND o.status <> 'Cancelled'
GROUP BY f.name, r.name
ORDER BY units_sold DESC, sales_value DESC
LIMIT 5;

-- Q5. Delivery boy performance: date/time arithmetic (minutes per delivery)
SELECT p.full_name AS delivery_boy, db.vehicle_type,
       COUNT(*) AS completed_deliveries,
       ROUND(AVG(EXTRACT(EPOCH FROM (d.delivered_at - d.assigned_at)) / 60), 1) AS avg_minutes
FROM delivery d
JOIN delivery_boy db ON db.person_id = d.delivery_boy_id
JOIN person p ON p.person_id = db.person_id
WHERE d.delivery_status = 'Delivered'
GROUP BY p.full_name, db.vehicle_type
ORDER BY avg_minutes;

-- Q6. Monthly orders and revenue: TO_CHAR date function
SELECT TO_CHAR(order_date, 'YYYY-MM') AS month,
       COUNT(*) AS orders,
       SUM(total_amount) AS total_sales
FROM orders
WHERE status <> 'Cancelled'
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month;

-- Q7. Customers who have never placed an order: subquery (NOT EXISTS)
SELECT p.person_id, p.full_name, c.registration_date
FROM customer c
JOIN person p ON p.person_id = c.person_id
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.person_id);

-- Q8. Foods priced above their restaurant's average: correlated subquery
SELECT f.name, f.price, r.name AS restaurant
FROM food f
JOIN restaurant r ON r.restaurant_id = f.restaurant_id
WHERE f.price > (SELECT AVG(f2.price) FROM food f2
                 WHERE f2.restaurant_id = f.restaurant_id)
ORDER BY r.name, f.price DESC;

-- Q9. String functions: UPPER, SPLIT_PART, LENGTH, SUBSTRING, CONCAT
SELECT UPPER(p.full_name) AS name_upper,
       SPLIT_PART(p.email, '@', 2) AS email_domain,
       LENGTH(p.full_name) AS name_length,
       STRING_AGG(CONCAT(SUBSTRING(pp.phone FROM 1 FOR 6), '****'), ', ' ORDER BY pp.phone) AS masked_phones
FROM person p
JOIN person_phone pp ON pp.person_id = p.person_id
WHERE p.person_type = 'Customer'
GROUP BY p.person_id, p.full_name, p.email
ORDER BY email_domain, name_upper;

-- Q10. Date functions: customer tenure
SELECT p.full_name, c.registration_date,
       CURRENT_DATE - c.registration_date AS days_registered,
       AGE(CURRENT_DATE, c.registration_date) AS tenure,
       TO_CHAR(c.registration_date, 'FMDay, DD Month YYYY') AS formatted_date
FROM customer c
JOIN person p ON p.person_id = c.person_id
ORDER BY c.registration_date;

-- Q11. Payment method share (%): window function
SELECT payment_method,
       COUNT(*) AS payments,
       SUM(amount) AS total_amount,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 1) AS pct_of_payments
FROM payment
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY payments DESC;

-- Q12. Orders with more than one payment attempt (failed then retried)
SELECT o.order_id, COUNT(pay.payment_id) AS attempts,
       STRING_AGG(pay.payment_status, ' -> ' ORDER BY pay.payment_id) AS history
FROM orders o
JOIN payment pay ON pay.order_id = o.order_id
GROUP BY o.order_id
HAVING COUNT(pay.payment_id) > 1;

-- Q13. Active carts and their current value
SELECT p.full_name, c.cart_id, SUM(ci.quantity) AS items,
       SUM(ci.quantity * ci.unit_price) AS cart_value
FROM cart c
JOIN person p ON p.person_id = c.customer_id
JOIN cart_item ci ON ci.cart_id = c.cart_id
WHERE c.status = 'Active'
GROUP BY p.full_name, c.cart_id
ORDER BY cart_value DESC;

-- Q14. Restaurant ranking by revenue: RANK() window function
SELECT r.name, SUM(o.total_amount) AS revenue,
       RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS revenue_rank
FROM restaurant r
JOIN orders o ON o.restaurant_id = r.restaurant_id
WHERE o.status <> 'Cancelled'
GROUP BY r.name;

-- Q15. Foods never ordered: NOT IN subquery
SELECT f.food_id, f.name, f.is_available
FROM food f
WHERE f.food_id NOT IN (SELECT DISTINCT food_id FROM order_item);

-- Q16. Order size category: CASE expression
SELECT order_id, total_amount,
       CASE WHEN total_amount >= 30 THEN 'Large'
            WHEN total_amount >= 25 THEN 'Medium'
            ELSE 'Small' END AS order_size
FROM orders
ORDER BY total_amount DESC;

-- Q17. Average order value per city
SELECT a.city, COUNT(*) AS orders,
       ROUND(AVG(o.total_amount), 2) AS avg_order_value,
       MAX(o.total_amount) AS biggest_order
FROM orders o
JOIN address a ON a.address_id = o.address_id
WHERE o.status <> 'Cancelled'
GROUP BY a.city
ORDER BY avg_order_value DESC;

-- Q18. Data integrity check: order total vs. sum of its items (0 rows consistent)
SELECT o.order_id, o.total_amount,
       SUM(oi.quantity * oi.unit_price) AS items_total
FROM orders o
JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.quantity * oi.unit_price);

-- Q19  Menu contents per restaurant: STRING_AGG over the M:N table
SELECT r.name AS restaurant, m.menu_name,
       STRING_AGG(f.name, ', ' ORDER BY f.name) AS foods
FROM menu m
JOIN restaurant r ON r.restaurant_id = m.restaurant_id
JOIN menu_food mf ON mf.menu_id = m.menu_id
JOIN food f ON f.food_id = mf.food_id
GROUP BY r.name, m.menu_name
ORDER BY r.name, m.menu_name;
