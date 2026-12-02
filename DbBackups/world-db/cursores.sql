/*
	los cursores nos permiten almacenar un conjunto de registros de una o variass tablas relacionadas
    en una estrcutura que podemos ir recorriendo de forma secuencial, es decir, registro a registro ir
    realizando operaciones diferentes de dependencia del cumplimiento de determindass condiciones.
    
    propiedades de los cursores:
    
    Asensitive: el servidor puede o no realizar una copia de la tabla resultante
    Read only: son solo lectura y no permite actualizar los registros. 
    Nonscrollable: solamente pueden ser recorridos en una direccion y no podemos saltarnos filas
				   por lo general son forward only
                   
	operaciones con los cursores:
    
    declarar el cursor declare. el primer paso es que tenemos que hacer para trabajar con cursor es declararlo la sintaxis para declarar
    un cursor es la siguiente:
    
    declare cursor_name cursor for select_statement;
    
    -- una vez declarado hay que abrirlo open
    
    open cursor_name;
    
    -- fetch: una vez que el cursor esta abierto podemos ir obteniendo cada una de las filas con fetch, la sintaxis es la siguiente
    
    fetch [[next] from] cursor_name into var_name [, var_name]... 
    
    cuando se esta recorriendo un cursor y no quedan mas registros (filas) por recorrer se lanza el error not found
    que corresponde con el valor sqlstate '02000' por lo cual cuando estemos
    trabajando con cursores es necesario declarar un handler para manejar este error.
    sintaxis:
				declare continue handler for not found ...;
			-- close cuando hemos terminado de trabajar con el cursor tenemos que cerrarlo.
*/

/*
	nuestro primer cursor. 
    
    va ir leyendo registros de dos tablas y va ir insertando en una tercera tabla en dependencia del cumplimiento de determinadas
    condiciones.
    
    el sp que contiene el cursor le vamos a llamar cursordemo1
*/



-- paso 1

drop database if exists test_cursores;
create database test_cursores;
use test_cursores;

-- paso 2
CREATE TABLE t1 (
    id INT UNSIGNED PRIMARY KEY,
    data VARCHAR(16)
);

CREATE TABLE t2 (
    i INT UNSIGNED
);

CREATE TABLE t3 (
    data VARCHAR(16),
    i INT UNSIGNED
);

insert into t1 values (1, 'A'), (2, 'B');
-- insert into t1 values (2, 'B');

insert into t2 values (10), (20);
-- insert into t2 values (20);

-- paso 3 crear el sp

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `cursorDemo1`()
BEGIN
	declare done int default false;
	declare a char(16);
    declare b, c int;
    declare cur1 cursor for select id, data from test_cursores.t1;
    declare cur2 cursor for select i from test_cursores.t2;
    -- el handler siguiente es para controlar que hacer cuando se llegue al final
    -- de los cursores que se genera la condicion de error not found
    -- observar que el handler va a continuacion de la declaracion de los cursores
    declare continue handler for not found set done = true;
    
    open cur1;
    open cur2;
    
    read_loop: loop
		fetch cur1 into b, a;
        fetch cur2 into c;
        
        -- comprobar si hemos llegado al final de algun cursor
        -- donde se generaria la condicion not found
        
        if done then
			leave read_loop;
        end if;
        
        if b < c then
			insert into test_cursores.t3 values (a,b);
		else 
			insert into test_cursores.t3 values (a,c);
        end if;
    end loop read_loop;
    
    close cur1;
    close cur2;
END$$
DELIMITER ;

CALL `test_cursores`.`cursorDemo1`();

/*el mismo sp usando el bucle while*/

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `cursorDemo2`()
BEGIN
	declare done int default false;
	declare a char(16);
    declare b, c int;
    declare cur1 cursor for select id, data from test_cursores.t1;
    declare cur2 cursor for select i from test_cursores.t2;
    -- el handler siguiente es para controlar que hacer cuando se llegue al final
    -- de los cursores que se genera la condicion de error not found
    -- observar que el handler va a continuacion de la declaracion de los cursores
    declare continue handler for not found set done = true;
    
    open cur1;
    open cur2;
    
    while done = false do
		fetch cur1 into b, a;
        fetch cur2 into c;
        
        -- comprobar si hemos llegado al final de algun cursor
        -- donde se generaria la condicion not found
        
        if not done then
        
			if b < c then
				insert into test_cursores.t3 values (a,b);
			else 
				insert into test_cursores.t3 values (a,c);
			end if;
        
        end if;
    end while;
    
    close cur1;
    close cur2;
END$$
DELIMITER ;

-- truncar la table t3

truncate table t3;

CALL `test_cursores`.`cursorDemo2`();


/*
ejercicio #1 del martes 1 de diciembre;

crear sp cursodemo3 a partir de los anteriores pero utilizando la sentencia de bucle repeat until
*/
DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `cursorDemo3`()
BEGIN
	declare done int default false;
	declare a char(16);
    declare b, c int;
    declare cur1 cursor for select id, data from test_cursores.t1;
    declare cur2 cursor for select i from test_cursores.t2;
    -- el handler siguiente es para controlar que hacer cuando se llegue al final
    -- de los cursores que se genera la condicion de error not found
    -- observar que el handler va a continuacion de la declaracion de los cursores
    declare continue handler for not found set done = true;
    
    open cur1;
    open cur2;
    
    repeat
		fetch cur1 into b, a;
        fetch cur2 into c;
        
        -- comprobar si hemos llegado al final de algun cursor
        -- donde se generaria la condicion not found
        
        if not done then
        
			if b < c then
				insert into test_cursores.t3 values (a,b);
			else 
				insert into test_cursores.t3 values (a,c);
			end if;
        
        end if;
    until done
    end repeat;
    close cur1;
    close cur2;
END$$
DELIMITER ;

-- truncar la table t3

truncate table t3;

CALL `test_cursores`.`cursorDemo3`();

/*ejercicio 1 cursores*/

/*
Escribe las sentencias SQL necesarias para crear una base de datos llamada cursores, una tabla llamada alumnos y 4 sentencias de inserción 
para inicializar la tabla. La tabla alumnos está formada por las siguientes columnas:
● id (entero sin signo y clave primaria)
● nombre (cadena de caracteres)
● apellido1 (cadena de caracteres)
● apellido2 (cadena de caracteres
● fecha_nacimiento (fecha)
Una vez creada la tabla se decide añadir una nueva columna a la tabla llamada edad que será un valor calculado a partir de la columna 
fecha_nacimiento. Escriba la sentencia SQL necesaria para modificar la tabla y añadir la nueva columna.
Escriba una función llamada calcular_edad que reciba una fecha y devuelva el número de años que han pasado desde la fecha actual hasta la fecha 
pasada como parámetro:
Función: calcular_edad
Entrada: Fecha
Salida: Número de años (entero)
Ahora escriba un procedimiento que permita calcular la edad de todos los alumnmos que ya existen en la tabla. 
Para esto será necesario crear un procedimiento llamado actualizar_columna_edad que calcule la edad de cada alumno y actualice la tabla. 
Este procedimiento hará uso de la función calcular_edad que hemos creado en el paso anterior.
*/

create database if not exists cursores;

use cursores;

CREATE TABLE `cursores`.`alumnos` (
    `id` INT UNSIGNED NOT NULL,
    `nombre` VARCHAR(45) NULL,
    `apellido1` VARCHAR(45) NULL,
    `apellido2` VARCHAR(45) NULL,
    `fecha_nacimiento` DATE NULL,
    PRIMARY KEY (`id`)
);
  
  INSERT INTO `cursores`.`alumnos` (`nombre`, `apellido1`, `fecha_nacimiento`) VALUES ('jhon', 'payan', '1994-01-25');
 INSERT INTO `cursores`.`alumnos` (`nombre`, `apellido1`, `fecha_nacimiento`) VALUES ('angie', 'solis', '1996-03-20');
  
  ALTER TABLE `cursores`.`alumnos` 
ADD COLUMN `edad` INT NOT NULL AFTER `fecha_nacimiento`;

DELIMITER $$
CREATE DEFINER=`root`@`%` FUNCTION `calcular_edad`(fecha_nacimiento date) RETURNS int
    DETERMINISTIC
BEGIN
	declare resultado int unsigned default 0;
    set resultado = (select timestampdiff(year,fecha_nacimiento,curdate()));
RETURN resultado;
END$$
DELIMITER ;

DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `actualizar_columna_edad`()
BEGIN
	declare done int default false;
	declare id_alumno int unsigned;
    declare fecha_nacimiento_alumno date;
    declare edad_alumno int;
    declare curAlumnos cursor for select id, fecha_nacimiento from alumnos;
	-- el handler siguiente es para controlar que hacer cuando se llegue al final
    -- de los cursores que se genera la condicion de error not found
    -- observar que el handler va a continuacion de la declaracion de los cursores
    declare continue handler for not found set done = true;
    
    open curAlumnos;
    
    read_loop: loop
		fetch curAlumnos into id_alumno, fecha_nacimiento_alumno;
        
        -- comprobar si hemos llegado al final de algun cursor
        -- donde se generaria la condicion not found
        
        if done then
			leave read_loop;
        end if;
        
        set edad_alumno = calcular_edad(fecha_nacimiento);
        update alumnos set edad = edad_alumno where id = id_alumno;
    end loop read_loop;
    
    close curAlumnos;
END$$
DELIMITER ;

CALL `cursores`.`actualizar_columna_edad`();

select * from alumnos;


















