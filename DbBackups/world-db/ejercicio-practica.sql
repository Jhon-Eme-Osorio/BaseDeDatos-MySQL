/*1. Consultas a una sola tabla
	 Enfoque: SELECT, alias (con y sin backticks), DISTINCT, LIMIT, WHERE (AND, OR, IS NULL, IS NOT NULL), LIKE y ORDER BY.   
	 
     1- BD: tienda — Recupera el nombre y el precio de todos los productos, usando alias con espacios (entre backticks) para las columnas.
     
     2- BD: jardineria — Muestra las distintas ciudades (ciudad) que existen en la tabla cliente, ordenadas alfabéticamente de forma ascendente y limitando 
     el resultado a los primeros 5 registros.
     
     3 -BD: jardineria — Recupera todos los pedidos (pedido) cuyo estado sea 'Entregado' y que no tengan fecha_entrega (IS NULL), ordenados por fecha_pedido de forma ascendente.
     
     4 -BD: jardineria — Obtén el nombre y el puesto (puesto) de los empleados (empleado) que sean 'Representante Ventas' o que no tengan jefe asignado (codigo_jefe IS NULL)
     
     5 -BD: tienda — Busca todos los productos cuyo nombre contenga la palabra 'Monitor' (usando LIKE con comodines %) y ordénalos por precio de mayor a menor
     
*/

-- 1
select nombre 'Nombre Producto' , precio 'Precio Producto'
from producto;

-- 2
select ciudad
from cliente
order by ciudad asc



