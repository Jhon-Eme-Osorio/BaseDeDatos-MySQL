/**que son los objetos almacenados ?
cada vez que se va ejecutar una consulta, entra en accion un componente
del sistema de gestion de base de datos denominado analizador/obtimizador de consultas,
que estudia el `plan de ejecucion de la consulta, es decir lo que tiene que hacer para devolvernos
lo que se pide, unas veces con solo ir al indice sera suficiente, otras habra que unir tablas, etc,
pero en cualquier caso es un tiempo que se pierde o se emplea que puede penalizar el rendimiento del sistema.
*/

/*los objetos almacenados son un conjunto de sentencias de sql que ya se guardan compilados, es decir, en el lenguaje
que entiende el motor de base de datos, de forma tal que el analizador de consultas no tiene
que pensar como ejecutar esas sentencias porque el plan de ejecucion ya esta guardado, compilado,
conjuntamente con todas las demas sentencias*/

/*tipos de objetos almacenados

1- funciones
2- procedimientos almacenados

3-triggers
son creados por los dba y odiados por los programadores. realmente las reglas de negocio de la empresa
se implementa en los triggers. un trigger es un codigo que responde a un evento
insertar,borrar,actualizar datos de una o varias tablas, y cuando se alcanza una condicion concreta pues se
dispara el codigo*/

/*que es una funcion almacenada, tambien conocida funcion definida por el usuario?

es un objeto que se crea con las sentencias create function y se invoca, es decir se llama con una clausula
select o dentro de una expresion. una funcion puede tener cero oo muchoas parametros de entrada y siempre
tiene que devolver un valor associado al nombre de la funcion
*/

/*que es un procedimiento almacenado  (stored procedure) en lo adelante sp?

es un objeto que se crea con la sentencia create procedure y se invoca con la sentencia call
un sp puede tener cero o muchos parametros de entrada y cero o muchos valores de salidad 
 */
 
 /*creacion de objetos almacenados
 
 se guardan a nivel de la base de datos, no a nivel de tablas*/
 
 use jardineria;
 /*creacion de nuestro primer sp
 
 para listar los productos de una gama concreta
 */
 
 DELIMITER $$
 /*delimiter para definir un sp es necesario modificar temporalmente el caracter separador que se utiliza
 para delimitar la sentencia sql, el punto y coma en este caso
 
 no siempre tiene que ser $$ tambien puede ser // o cualquier caracter que no estes usando en el sp*/
 


DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `listar_producto`(in gama varchar(50))
BEGIN
select * from producto p where p.gama = gama;
END$$
DELIMITER ;



/*invocar o llamar al sp listar_productos*/
SET @gama = 'Herramientas';
call listar_producto(@gama );

/*otro ejemplo de creacion de sp

contar los productos que son de una gama que se recibe como parametros y
devolver el resultado
*/

/*invocar el  sp contar_producto*/

set @resultado = 0;
call contar_productos(@gama, @resultado);

/*como consultar el parametro de salida o el resultado del sp anterior*/


 select @resultado `total de productos`;
 
 select concat("el total de productos de la gama: ",@gama, ", es: ", @resultado) `total gama`;
 
 
 /*parametros de un procedimiento almacenado
 
 1- entrada in se indica poniendo la palabra in delante del nombre del parametro, los
 parametros de entrada no puedencambiar su valor dentro de procedimiiento, es decir no se puede modificar. en los lenguajes
 de programacion, como java, por ejemplo, seria equivalente a pasar un parametro por valor.
 
 2- salida out se indica poniendo la palabara out delante del nombre del parametro. cuando se invoca el sp empiezan con un valor inicial y cuando finaliza
 la ejecucion del sp pueden terminar con un valor diferente. en programacion es equivalente a pasar un parametro
 por referencia se pasa la direccion de donde esta almacenado el valor en lugar del valor en si
 
 3- entra/salida  inout es una combinacion de los tipos in y out.*/
 
 /*tipos de variables en mysql y en sql en general
 
 1- variables locales: se declaran utilizando la palabrareservada declare dentro de un sp, una funcion, un trigger, un cursor, etc.
    la sintaxis es la siguiente: 
    
    declare total int unsigned default 10;
    
    importante el alcance, ambito (scope) de validez de una variable local es el bloque (begin... end) donde se declara
    
    ejemplo:
    */
    DELIMITER $$
CREATE DEFINER=`root`@`%` PROCEDURE `contar_productos_variante_3_variable_local`(in gama varchar(50), out total int)
BEGIN
	declare temporal int unsigned default 0;
	select count(*) from producto p where p.gama = gama into total;
    
    set total = temporal;
END$$
DELIMITER ;
/*
    
 2- variables definidas por el usuario en el ambito de la sesion: se declaran precedidas por el caracter @
	y tienen validez. alcance, ambito (scope), durante la sesion y evidentemente cuando se cierra la 
    sesion pierden su valor
    
 3- variables del sistema se utilizan pa la configuracion de mysql y estan precedidas de @@ 
	no se recomienda utilizar estos caractares para declarar una variable de sesion ejemplo:
    seria la siguiente , la que hemos utilizado para establecer el idioma que seria 
    
    set @@global.lc_time_names = 'es_ES';
	
    */
    
    /*sintaxis de crear una funcion
	  concretamente funcion que devulve el total de productos de una gama que se recibe como parametros
    */
    
    /*para invocar la funcion no se utiliza la sentencia call*/
    set @xx = `contar_productos`("Frutales");
    
    select concat("el resultado de la llamada a la funcion es: ", @xx);
    
/*tambien se puede invocar dentro de una sentencia select y evaluarse en una expresion tambien*/

select contar_productos("Ornamentales");

select concat("el total de productos de la gama es: ",contar_productos("Ornamentales"));

/*caracteristicas de la funcion 
despues de la definicion del tipo de dato que devolvera la funcion (returns), tenemos que indicar
las caracteristicas de la funcion y las opciones disponibles son las siguientes: 
deterministic: una funcion es determinista si y solo si devuelve simepre el mismo resultado
cuando se utiliza los mismos parametros de entrada.

not deterministic: una funcion es no determinista si no siempre devuelve el mismo resultado, aunque se utilicen
los mismos parametros de entrada en muchos sistemas de gestion de base de datos, es la caracteristicas que se seleccionan por defecto 
si no se establece una caracterisca concreta. pero en mysql no, hay que establecer una caracteristicas

contaiins sql: indica que la funcion contiene sentencias sql, pero no contienen sentencias de manipulacion de datos (dml)
(data modification language) y tambien existe el grupo DDL (data definition language)

no sql: la funcion no contiene sentencias de sql

reads sql data: indica que la funcion no modifca los datos de la base de datos y que contiene sentencias de lectura de datos como
la sentencia select.

modifies sql data: indica que la funcion si puede modificar los datos de las tablas de la base de datos,
puesto que contiene sentencias insert, delete, update listar_producto

*/
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 