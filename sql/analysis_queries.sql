-- Anzahl Bestellungen pro Status
SELECT order_status, COUNT(*)
FROM orders
GROUP BY order_status
ORDER BY COUNT(*) DESC;

-- Anzahl Verkäufer pro Bundesstaat
SELECT seller_state, COUNT(*)
FROM sellers
GROUP BY seller_state
ORDER BY COUNT(*) DESC;

-- Durchschnittlicher Zahlungsbetrag pro Zahlungsmethode
SELECT payment_type, AVG(payment_value) AS avg_payment
FROM order_payments
GROUP BY payment_type
ORDER BY avg_payment DESC;

-- Gesamtumsatz
SELECT SUM(payment_value) AS total_revenue
FROM order_payments;

-- Bestellungen mit Kundenstadt (JOIN)
SELECT o.order_id, o.order_status, c.customer_city, c.customer_state
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LIMIT 100;

-- Top 10 Städte nach Bestellanzahl
SELECT c.customer_city, COUNT(*) AS nb_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_city
ORDER BY nb_orders DESC
LIMIT 10;

-- Durchschnittliche Bewertung pro Produktkategorie
SELECT p.product_category_name, ROUND(AVG(r.review_score), 2) AS avg_score
FROM order_reviews r
JOIN order_items oi ON r.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY avg_score DESC;

-- Monatlicher Umsatz
SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month, SUM(op.payment_value) AS revenue
FROM orders o
JOIN order_payments op ON o.order_id = op.order_id
GROUP BY month
ORDER BY month;