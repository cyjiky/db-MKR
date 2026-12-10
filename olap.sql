-- 1. Обчислити загальний дохід за типом події
SELECT 
	e.event_type, 
	SUM(t.price) AS total_price 
FROM events AS e 
JOIN ticket_types t_types ON t_types.event_id = e.id 
JOIN tickets t ON t.ticket_type_id = t_types.id 
JOIN orders o ON o.id = t.order_id AND o.status = 'PAID'
GROUP BY 1
ORDER BY 2 DESC;

-- 3. Обчислити середню ціну квитка за майданчиком
SELECT 
	loc.id, loc.name,
	AVG(t.price) AS avg_price
FROM locations AS loc
JOIN events AS e ON e.location_id = loc.id 
JOIN ticket_types AS t_types ON t_types.event_id = e.id 
JOIN tickets t ON t.ticket_type_id = t_types.id 
JOIN orders AS o ON o.id = t.order_id AND o.status = 'PAID'
GROUP BY loc.id, loc.name
ORDER BY avg_price DESC;