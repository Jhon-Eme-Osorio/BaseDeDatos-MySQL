/*declare handler_action handler
	for condition_value [,condition_value]...
    statement
    
    handler_action: {
    continue
    | exit
    |undo
    }
    
condition value: {
		mysql_error_code
	| sqlstate [value] sqlstate_value
	| condition_name
	| sql_warning
	| not found
	| sqlexception
}

    */
    
/*
	ejemplo #1. declare continue handler
    
    maneja el error (1022) o la condicion (sqlstate '23000') que se generea cuando se intenta insertar un regisstro en una tabla
    que generaria una clave (key) duplicada
*/

-- paso #1

drop database if exists test2;
create database test2;
use test2;

-- paso #2

create table test2.t (s1 int, primary key (s1));

-- paso #3

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handler_demo`()
BEGIN
	declare continue handler for sqlstate '23000' set @x = 1;
    
    set @x = 1;
    insert into test2.t values (1);
    set @x = 2;
    insert into test2.t values (1);
    set @x = 3;
END$$
DELIMITER ;

CALL `test2`.`handler_demo`();
select @x;


/*modificar el sp handlerdemo para mejorar una condicion llamada registro duplicado*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handler_demo_ejercicio_1`()
BEGIN
	declare registro_duplicado condition for sqlstate '23000';
	declare continue handler for registro_duplicado set @x = 1;
    
    set @x = 1;
    insert into test2.t values (1);
    set @x = 2;
    insert into test2.t values (1);
    set @x = 3;
END$$
DELIMITER ;

CALL `test2`.`handler_demo_ejercicio_1`();
select @x;

/*
	ejemplo #2 declare exit handler
    
    
*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `handler_demo_exit`()
BEGIN
	declare registro_duplicado condition for sqlstate '23000';
	declare exit handler for registro_duplicado set @x = 1;
    
    set @x = 1;
    insert into test2.t values (1);
    set @x = 2;
    insert into test2.t values (1);
    set @x = 3;
END$$
DELIMITER ;

/*eliminar los registros de la tabla t, previamente*/

truncate table test2.t;

CALL `test2`.`handler_demo_exit`();
select @x;

/*ejercicio #2 
	
    modificar el sp anterior para salir y no hacer absolutamente nada es decir no ejecutar ninguna sentencia sql
    mostrar el valor de la variable de sesion @x
*/



CALL `test2`.`handler_demo_exit2`();
select @x;




























