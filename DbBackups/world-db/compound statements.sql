/*
	Las Sentencias Compuestas (Compound Statements) se encuentran en:
https://dev.mysql.com/doc/refman/9.7/en/sql-compound-statements.html

A compound statement is a block that can contain other blocks;
declarations for variables, condition handlers, and cursors;
and flow control constructs such as loops and conditional tests.
*/

/*Estructuras de Control (Flow Control Constructs).
	sentencias para el control (flow control constructs)
    sentencias para el control de flujo de ejecucionn de un script (conjunto de 
    sentencias de sql que tiene relacion entre ellas)
    
 1- sentencias condicionales, que como su nombre indica, evalua una condicion, es decir
	una expresion que tiene que dar como resultado un valor booleano verdadero o falso
    para que la ejecucion del script continue por una via o otra.
    if-then-else
    
    La sintaxis:

	IF search condition THEN statement list
		[ELSEIF search condition THEN statement list] ...
		[ELSE statement_list]
	END IF

a modo de ejemplo vamos a crear la funcion: SimpleCompare que esta en la documentacion oficial:
https://dev.mysql.com/doc/refman/9.7/en/if.html

como la funcion no utiliza sentencias sql es mejor crear una base de datos aparte

*/

drop database if exists test;
create database test;
use test;

/*llamada de la funcion*/

select `test`.`simplecompare`(10, 5);
select `test`.`simplecompare`(10, 10);
select `test`.`simplecompare`(5, 10);

/*sentencia condicional case es una alternativa a la sentencia if then else
recomendable cuando hay que evaluar muchas condiciones

a modo de ejemplo:

definir el siguiente sp que muestra un mensaje en relacion con el dia de la semana que recibe como parametro */

set @dia = 'viernes';
CALL `test`.`case_example`(@dia,@result );

select @result;

/*ejercicio #1 del viernes 27 de noviembre
crear una funcion que reciba como parametro una fecha y extraiga el dia de la semana
y muestre un mensaje en dependencia al dia de la semana en cuestion es decir muy similar
al sp case_example
*/

select `test`.`date_day_exercise_1`('2026-11-27');

/*sentencias repetitivas o en bucles
estas sentencias, como su nombre indica, posibilitan ejecutar un grupo de sentencias mientras se cumpla, 
o hasta que se cumpla una condicion determinada o se deje de cumplir

1- loop
2- repeat
3- while
*/

/*loop
sintaxias: 

			[begin_label:] LOOP
				statement_list
			END LOOP [end_label]
            
a modo de ejemplo:

crear un sp que incremente el valor de un parametro de entrada hasta que se alcance el valor de 10

*/

use test;
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `doiterate`(p1 int)
BEGIN
	label1: loop
		set p1 = p1 + 1;
        if p1 < 10 then
			iterate label1;
		end if;
        leave label1;
    end loop label1;
    set @xxx = p1;
END$$
DELIMITER ;

set @p11 = 2;
CALL `test`.`doiterate`(@p11);
select @xxx;

/*otro ejemplo del loop
crear un sp que incremente el valor de un contador hasta que se alcance un valor de tope que tambien se recibe como 
parametro, la suma acumulada sera un parametro de salida del sp
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_loop`(in tope int, out suma int)
BEGIN
	declare contador int default 0;
    
    set contador = 1;
    set suma = 0;
    
    bucle: loop
		if contador > tope then
			leave bucle;
		end if;
        -- concepto de acumulador
        set suma = suma + contador;
        set contador = contador + 1;
    end loop bucle;
END$$
DELIMITER ;

set @tope = 20;
CALL `test`.`ejemplo_bucle_loop`(@tope,@suma);
select @suma;

/*sentencia  de bucle repeat
sintaxis: 
[begin_label:] REPEAT
    statement_list
UNTIL search_condition
END REPEAT [end_label]

a modo de ejemplo el mismo sp anterior pero con repeat en lugar de loop
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_repeat`(in tope int, out suma int)
BEGIN
	declare contador int;
    
    set contador = 1;
    set suma = 0;
    
    repeat
		set suma = suma + contador;
        set contador = contador + 1;
	until contador > tope
    end repeat;
END$$
DELIMITER ;

set @tope = 10;
CALL `test`.`ejemplo_bucle_repeat`(@tope,@suma );
select @suma;

/*sentencia while
sintaxis: 


a modo de ejmplo el mismo sp
*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `ejemplo_bucle_while`(in tope int, out suma int)
BEGIN
	declare contador int;
    set contador = 1;
    set suma = 0;
    
    while contador <= tope do
		set suma = suma + contador;
        set contador = contador + 1;
	end while;
END$$
DELIMITER ;

CALL `test`.`ejemplo_bucle_while`(@tope, @suma);
select @suma;


















