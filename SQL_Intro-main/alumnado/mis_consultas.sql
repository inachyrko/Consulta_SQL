-- SESIÓN 01 · Escribe aquí tus consultas
-- 1. una fila en orders representa un pedido con id y sus datos
--`order_id` IDENTIFICADOR, `customer_id`-INT, `region` TEXT, `amount`REAL, `order_status` TEXT

SELECT order_id, amount
FROM orders;
--**Ahora te toca**
--1. Muestra `order_id` y `order_status`.
SELECT order_id, order_status
FROM orders;
--2. Muestra `order_id`, `region` y `amount`.
SELECT order_id, region, amount
FROM orders;
--3. Renombra `amount` como `importe_euros`.
SELECT order_id, region, amount AS importe_euros
FROM orders;
--4. Calcula un 5% hipotético del importe y llámalo 
SELECT order_id, 
amount AS importe_euros,
amount*5/100 AS importe_euros5
FROM orders;
--## P3 · Filtrar pedidos (35 min)
SELECT order_id, amount
FROM orders
WHERE amount >= 100;

--**Ahora te toca**
--1. Muestra los pedidos cuyo estado sea `paid`.
SELECT order_id, amount
FROM orders
WHERE order_status= 'paid';
--2. Muestra los pedidos de región `Norte`.
SELECT order_id, amount
FROM orders
WHERE region= 'Norte';
--3. Muestra los pedidos con importe inferior a 60 €.
SELECT order_id, amount
FROM orders
WHERE amount>60;
--4. Muestra los pedidos `paid` de importe superior a 100 €.
SELECT order_id, order_status, amount
FROM orders
WHERE order_status= 'paid' AND amount>60;
--5. Muestra los pedidos pendientes o cancelados que tengan importe de al menos 50 €. Usa paréntesis.
SELECT order_id, order_status, amount
FROM orders
WHERE (order_status= 'cancelled' OR order_status= 'pending') 
	AND amount>=50 
-- 6. La última consulta necesita OR porque un pedido solo puede tener un estado:
--    no puede ser 'pending' y 'cancelled' a la vez, así que buscamos los pedidos
--    que cumplan una condición u otra.

-- ## Reto final individual (25 min)
---La persona responsable de Atención al Cliente necesita **identificador, cliente, estado e importe** de pedidos de la región `Sur`, con estado `pending` e importe >= 60. Da un alias claro al importe.
SELECT order_id     AS n_pedido,
       customer_id  AS cliente,
       order_status AS estado_de_compra,
       amount       AS importe
FROM orders
WHERE UPPER(region) = 'SUR'
  AND LOWER(order_status) = 'pending'
  AND amount >= 60;
--**Entrega:** consulta, número de resultados y dos frases de interpretación
-- Número de resultados: 3
-- Interpretación: En la región Sur hay 3 pedidos con estado de pedido 'pending' con un importe de  mas que 60 euros

---RETO--NOT-----
SELECT order_id AS n_pedido,
	customer_id AS cliente, 
	order_status AS estado_de_compra, 
	amount AS importe
FROM orders 
WHERE NOT UPPER(region)!='SUR' 
	AND lower(order_status)!='pending' 
	AND NOT amount >= 60	
