/*primero utilizaremos la base de datos empresa

que vamos hacer? eliminar los telefonos
correspondientes a un empleado concreto

no siempre la base de datos es propiedad nuestra y podemos por ejemplo, configurar las relaciones para
que las actualizaciones y el borrado se propaguen en cascaada a los hijos,
por que no somos DBA (data base administrator) y no tenemos los privilegios para hacerlo,
ademas los dba acostumbran a exigir el uso de PK en operaciones de borrado y actualizacion

es decir vamos a ver como se procede cuando no es posible que cuando se elimine o actualice un empleado los cambios se propaguen a telefonos y correo

Nota: hasta el presente las consultas de selecion no las hemos realizado en el marco de una transaccion, pero el resto de la consulta se 
sugiere hacerlas en el marco de una transaccion, como es el borrado y las actualizaciones, las sentencias de insert into no

que es una transaccion? es un conjunto de operaciones, un conjunto de sentencias sql, en este caso, que el sistema ve como si fuera
una sola operacion, es una apuesta de todo o nada, es decir, que si falla alguna operacion, hay que desahacer todas las demas rollback
y si todas las operaciones han tenido exito, se confirman entonces commit

es una buena practica de programacion tener las sentencias de rollback y commit entrecomentarios y poder ejecutarlas sin descomentarlas*/

use empresa;

-- como se inicia una transaccion?

start transaction;

/*cuando se estan en una transacion las tablas de la base de datos no se modifica hasta que se ejecute un coomit explicitamente*/

/*comprobar si es posible eliminar los telefonos correspondientes a un empleado sin especificar la pk de la tabla telefono*/

table telefono;

delete from telefono where empleado_id = 1;
/*en el caso que no haya sido posible ejecutar la sentencia anterior por la seguridad
esta bien configurada por los dba, se procedera de la siguiente forma*/

start transaction;
/*variante 1

crenado una tabla temporal con todos los id de la tabla telefonono*/

create temporary table ids select id from telefono;

table ids;



/*para eliminar los telefonos del empleado cuyo id es 1, es decir
los registros donde el campo empleado_id = 1*/

delete from telefono where id = any(table ids) and empleado_id = 1; 

/*recordar que el operador any es lo mismo que in pero != any no es lo mismo que not in*/

delete from telefono where id  in (table ids) and empleado_id = 1; 

/*variante 2*/

/*utilizando una tabla derivada*/

delete telefono
from telefono join (select id from telefono) dt on telefono.id = dt.id 
and telefono.empleado_id = 3;


-- rollback;
-- commit;