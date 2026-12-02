/*documentacion oficial mysql 9.7

https://dev.mysql.com/doc/refman/9.7/en/date-and-time-functions.html

utilizamos la base de datos jardineria*/

use jardineria;

/*para recuperar la fecha actual*/
/*formato canonico*/
select curdate();

-- agregar o sumar 31 dias a la fecha actual
select date_add(curdate(), interval 31 day);
select adddate(current_date(),  2 );

-- recuperar el nombre del dia de hoy

select dayname(curdate()) `dia semana`;

/*para poder mostrar el nombre de los dias de la semana y los meses del año, en un idoma concreto*/
/*primero recuperamos el valor de la variable que nos permite establecer el idioma*/
SELECT @@lc_time_names;
/*para establecer el idioma a español de españa*/
SET @@lc_time_names = 'es_ES';

/*utilizando la bd jardineria

recuperar los pedidos que se han efectuado en los ultimos 5 dias del mes
consideramos el campo fecha_pedido de la tabla pedido */

use jardineria;

/*#1 variante*/
explain select *
from pedido
where fecha_pedido >= date_sub(LAST_DAY(fecha_pedido), interval 5 day);

/*#2 segunda variante usando el operador between*/

select *
from pedido
where fecha_pedido between date_sub(last_day(fecha_pedido), interval 5 day)
and last_day(fecha_pedido);

/*#3 variante utilizando la funcion datediff()*/

select *
from pedido
where datediff(last_day(fecha_pedido), fecha_pedido) <= 5;













