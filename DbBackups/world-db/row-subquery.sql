/*comprobar la existencia de las tablas t1 y t2, eliminandolas si existen*/

drop table if exists t1, t2;


create temporary table t1 (c1 int not null, c2 int not null, c3 int not null);
create temporary table t2 (c1 int not null, c2 int not null, c3 int not null);

insert into t1 values (1, 2, 3),(2,2,2), (3,3,3);
insert into t2 values (5,5,5), (2,2,2), (4,4,4), (3,3,3);

table t1;
table t2;

select c1, c2, c3
from t1
where row(c1, c2, c3) in (select c1, c2, c3 from t2);

/*creacion de tabla temporal a partir de tabla existentes
por ejemplo de la base de datos world de la tabla country crear una tabla temporal*/

use world;

create temporary table t3
select Name, Continent, Region, SurfaceArea, IndepYear, Population
from country;


table t3;
table country;

/* Ejercicio # 1 del Martes 24 de Noviembre  *  * 
1- Crear tabla temporal t4 con los campos Code, Name, Continent,  * Region, SurfaceArea, IndepYear, Population. 
Hacer que el campo Code  *sea PK  
* 2- Crear una tabla temporal t5 a partir de la tabla countryLanguage  
* 2- Eliminar de la tabla t4 los paises que tengan menos de 4 lenguas oficiales  
* No olvidar hacer la operacion de borrado en el marco de una transacion  
* Nota: Previamente, crear una tabla temporal t6 con los paises que tengan  * menos de 4 lenguas oficiales */

start transaction;

create temporary table t4 
select Code, Name, Continent, Region, SurfaceArea, IndepYear, Population
from country;

table t4;

create temporary table t5
select *
from countrylanguage;

table t5;
table countrylanguage;

create temporary table t6
select CountryCode
from t5
where IsOfficial = 'T'
group by CountryCode
having count(*) < 4;

table t6;

delete from t4
where Code in (select Countrycode from t6);

/**SOLUCION PROFE  * */
/* Ejercicio # 1 del Martes 24 de Noviembre  
1- Crear tabla temporal t4 con los campos Code, Name, Continent,  * Region, SurfaceArea, IndepYear, Population. 
Hacer que el campo Code  *sea PK  
* 2- Crear una tabla temporal t5 a partir de la tabla countryLanguage  
* 3- Eliminar de la tabla t4 los paises que tengan menos de 4 lenguas oficiales  
* 4- No olvidar hacer la operacion de borrado en el marco de una transacion  
* 5- Nota: Previamente, crear una tabla temporal t6 con los paises que tengan   menos de 4 lenguas oficiales */

-- comprobar si la tabla t4 existe y eliminarla si es asi
-- 1
use world;

drop table if exists t4;

create temporary table t4
select Code, Name, Continent, Region, SurfaceArea, IndepYear, Population
from country;

ALTER TABLE t4 ADD PRIMARY KEY (Code);

table t4;
describe t4;

-- 2
drop table if exists t5;

create temporary table t5
select *
from countrylanguage;

alter table t5 add primary key (CountryCode);

describe t5;

-- 3
/*previamente creamos la tabla t6*/

drop table if exists t6;

create temporary table t6
select co.Code, co.Name, co.Continent, co.Region, count(cl.Language) `total idiomas`
from country co left join countrylanguage cl on co.Code =cl.CountryCode
and cl.IsOfficial = 'T'
group by co.Code
having `total idiomas` < 4
order by `total idiomas` desc;

table t6;

start transaction;

delete t4
from t4 inner join (table t6) dt on t4.Code = dt.Code;

-- rollback
-- commit




