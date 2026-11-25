/*que es una tabla derivada

es una expresion (combinacion de operadores y operandos, que hay que evaluar
para obtener un resultado concreto; en este caso, una expresion de tabla,
se evalua y da como resultado un conjunto (resultset) de filas y columnas) 
de tabla, y se utiliza en la clausula from de la consulta principal, entre parentisis

las tablas derivadas se utilizan como alternativa a la tablas temporales y existen consultas que no se pueden implementar
si no se utiliza una tabla temporal o mejor una tabla derivada */

/*Una tabla temporal, como la que vamos a crear a continuacion,solo existira durante la sesion, es decir
durante la conexion que hemos establecido con el motor de base de datos uanvez hemos cerrado la session la tabla temporal se elimina sola
de forma automatica*/

/*creacion de tabla temporal*/

create temporary table t1 (s1 int not null, s2 char(5) not null, s3 float not null);

select * from ejemplo_exists.t1;

insert into t1 values (1, '2', 3.0), (2, '3', 4.0);


table t1;

/* creacion de la tabla derivada, a partir de la tabla temporal t1, en todos los casos
variante #1

sin definir alias para los campos de la expresion  de tabla que aparece en la clausula from entre parientes*/

select s1, s2, s3
from (select s1, s2, s3 from t1) dt;

/*variante #2

definiendo alias para los campos de la expresion de tabla*/

select sb1, sb2, sb3
from (select s1 sb1, s2 sb2, s3 sb3 from t1) dt
where sb1 > 1;

/*variante #3

agregando una lista con los nombres que le vamos asignar a los campos de la expresion de tabla, es decir a la
tabla derivada
*/

select sb1, sb2, sb3
from (select * from t1) dt (sb1, sb2, sb3);

/*preparando las condiciones para utilizar una tabla derivada en un tipo de consulta que no se puede efectuar sin 
la tabla derivada, o una tabla temporal*/

/*creamos una tabla temporal con registros repetidos*/

create temporary table t2 (columna1 int not null);

insert into t2 values (2), (2), (2), (4), (4), (5), (5), (5);

table t2;

/*queremos obtner el promedio de la suma de los valores que son iguales en la tabla t2*/

select avg(sum(columna1))
from t2
group by column1;

/*da eror y la solucion es crear una tabla derivada*/

select avg(dt.suma_columna1) `promedio de la suma parcial`
from (select sum(columna1) suma_columna1  from t2 group by columna1) dt;



