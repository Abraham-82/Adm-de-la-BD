--Creación de la tabla Empleados
create table Empleados (
Nombre_empledado varchar(120) not null, 
Direccion_empledo varchar(50) not null, 
Numero_telefono varchar(12) not null, 
Edad_empleado int not null,
Sucursal_asignada int not null, 
Correo_elect_empleado varchar(40) not null,
pasw_empleado varchar(18) not null
)
--drop table Empleados

--Creación de la tabla Sucursales
create table Sucursales(
Numero_sucursal int primary key, 
Nombre_sucursal varchar(40) not null, 
Nombre_persona_encargada_sucursal varchar(120) not null, 
Direccion_sucursal varchar(100) not null, 
Numero_telefono_sucursal varchar(12) not null,
Ciudad varchar(40) not null,
Estado varchar(40) not null
)

--drop table Sucursales

--Integrar datos en tabla sucursales
insert into Sucursales(
Numero_sucursal, 
Nombre_sucursal, 
Nombre_persona_encargada_sucursal, 
Direccion_sucursal, 
Numero_telefono_sucursal,
Ciudad,
Estado)
Values (1,'Akira’s Boutique: Las Mercedes','Sonia Alejandra Fernández Moreno','Calle Roble #507 Fracc. Las Mercedes','444 783 1225','San Luis Potosí','San Luis Potosí')
;
insert into Sucursales
values(2,'Akira’s Boutique: Obraje','Fernando Calderón Ayala','Calle Dr. Jesús Díaz de León #438 col. Obraje','449 378 0921','Aguascalientes','Aguascalientes')
;
insert into Sucursales
values(3,'Akira’s Boutique: Galerías Mazatlán','Daniela Fernanda Díaz Ordaz','Av. de la Marina #6204, Marina, local 35','669 293 2059','Mazatlán','Sinaloa')
;
insert into Sucursales
values(4,'Akira’s Boutique: Zapopan','Mario Alberto Jiménez Salcido','Av. Manuel J. Clouthier 525 col. Benito Juárez','333 784 1230','Zapopan','Jalisco')
;
insert into Sucursales
values(5,'Akira´s Boutique: Melchor','Yesenia Guadalupe Campos Rojo','Av. Melchor Ocampo #2528 Zona Centro','614 390 6721','Chihuahua','Chihuahua')
;
insert into Sucursales
values(6,'Akira’s Boutique: Constitución','Tamara Alejandra Bernal Ramos','Calle Constitución #106 Zona Centro','618 196 2954','Durango','Durango')
;
insert into Sucursales
values(7,'Akira’s Boutique: Centro','Samuel Enrique Barrios Enciso','Av. Hidalgo #338 Zacatecas Centro','492 930 1250','Zacatecas','Zacatecas')


--integrar datos en tabla empleados

insert into Empleados (
Nombre_empledado, 
Direccion_empledo, 
Numero_telefono, 
Edad_empleado,
Sucursal_asignada, 
Correo_elect_empleado,
pasw_empleado)
Values (
'Sonia Alejandra Fernández Moreno','Calle Juarez #5 Fracc. Las Mercedes','777 783 2226','25','1','soniaF@gmail.com','Sonia82');

insert into Empleados
values('Fernando Calderón Ayala','Calle Díaz Ordaz #8 col. Obraje','779 378 7922','25','2','Fcalderon@gmail.com','Ferna82');

insert into Empleados
values('Daniela Fernanda Díaz Ordaz','Marina #20, Marina','669 293 2769','29','3','DiazDaniel55@gmail.com','Danie86');

insert into Empleados
values('Mario Alberto Jiménez Salcido','Calle Pino 789 col. Bosques','333 787 2237','30','4','MJS_bosques@gmail.com','Mario87');

insert into Empleados
values('Yesenia Guadalupe Campos Rojo','Calle Agustin #55 int 1 Zona SUR','627 397 6722','37','5','YeseniaC@gmail.com','Yesen94');

insert into Empleados
values('Tamara Alejandra Bernal Ramos','Calle Constitución #106 Zona Centro','628 296 2967','30','6','AlejandraR@gmail.com','Tamar87');

insert into Empleados
values('Samuel Enrique Barrios Enciso','Calle 55 # 1338  Centro','792 937 2267','25','7','E_Barrios25@hotmail.com','Samue82')

insert into Empleados values('Susan Gomez','Calle Juarez #5 Fracc. Las Mercedes','000 083 2226','32','1','Susan793@gmail.com','32Susan21639');
insert into Empleados values('Matthew Jones','Calle Díaz Ordaz #8 col. Obraje','009 308 0922','62','2','Matthew823@gmail.com','62Matthew4335');
insert into Empleados values('Nancy Arias','Marina #20, Marina','669 293 2069','42','3','Nancy803@gmail.com','42Nancy1506');
insert into Empleados values('Benjamin Williams','Calle Pino 789 col. Bosques','333 080 2230','34','4','Benjamin795@gmail.com','34Benjamin9699');
insert into Empleados values('Melissa Nicholson','Calle Agustin #55 int 1 Zona SUR','620 390 6022','32','5','Melissa793@gmail.com','32Melissa8711');
insert into Empleados values('Sarah Jennings','Calle Constitución #106 Zona Centro','628 296 2960','38','6','Sarah799@gmail.com','38Sarah8001');
insert into Empleados values('Nathan Marshall','Calle 55 # 1338  Centro','092 930 2260','26','7','Nathan787@gmail.com','26Nathan5259');
insert into Empleados values('Gwendolyn Turner','Calle Juarez #5 Fracc. Las Mercedes','000 083 2225','38','1','Gwendolyn799@gmail.com','38Gwendolyn4045');
insert into Empleados values('Richard Hayes','Calle Díaz Ordaz #8 col. Obraje','009 308 0922','23','2','Richard784@gmail.com','23Richard18557');
insert into Empleados values('Jesus Roberts','Marina #20, Marina','559 293 2059','56','3','Jesus817@gmail.com','56Jesus3535');
insert into Empleados values('Irma Hinojosa','Calle Pino 789 col. Bosques','333 080 2230','59','4','Irma820@gmail.com','59Irma20036');
insert into Empleados values('Dawn Lee','Calle Agustin #55 int 1 Zona SUR','520 390 5022','31','5','Dawn792@gmail.com','31Dawn14512');
insert into Empleados values('Whitney Williams','Calle Constitución #106 Zona Centro','528 295 2950','22','6','Whitney783@gmail.com','22Whitney1728');
insert into Empleados values('Terry Harris','Calle 55 # 1338  Centro','099 930 9950','43','7','Terry804@gmail.com','43Terry1663');
insert into Empleados values('Danielle Brown','Calle Juarez #5 Fracc. Las Mercedes','000 083 9995','35','1','Danielle796@gmail.com','35Danielle3757');
insert into Empleados values('Amador Roybal','Calle Díaz Ordaz #8 col. Obraje','009 308 0999','54','2','Amador815@gmail.com','54Amador7851');
insert into Empleados values('David Nguyen','Marina #20, Marina','559 993 9059','44','3','David805@gmail.com','44David8310');
insert into Empleados values('Norma Lugo','Calle Pino 789 col. Bosques','333 080 9930','35','4','Norma796@gmail.com','35Norma17246');
insert into Empleados values('Jennifer Scott','Calle Agustin #55 int 1 Zona SUR','590 390 5099','47','5','Jennifer808@gmail.com','47Jennifer20413');
insert into Empleados values('David Hernandez','Calle Constitución #106 Zona Centro','598 995 9950','38','6','David799@gmail.com','38David1556');
insert into Empleados values('James Bradford','Calle 55 # 1338  Centro','099 930 9950','34','7','James795@gmail.com','34James19077');
insert into Empleados values('Noemí Mora','Calle Juarez #5 Fracc. Las Mercedes','777 783 1116','24','1','Noemí785@gmail.com','24Noemí7202');
insert into Empleados values('Alta Gracia Alonzo','Calle Díaz Ordaz #8 col. Obraje','779 378 7911','41','2','Alta Gracia802@gmail.com','41Alta Gracia21982');
insert into Empleados values('Ramón Valenzuela','Marina #20, Marina','669 193 1769','45','3','Ramón806@gmail.com','45Ramón18543');
insert into Empleados values('Karla Flórez','Calle Pino 789 col. Bosques','333 787 1137','35','4','Karla796@gmail.com','35Karla14433');
insert into Empleados values('Cathy Smith','Calle Agustin #55 int 1 Zona SUR','617 397 6711','33','5','Cathy794@gmail.com','33Cathy7910');
insert into Empleados values('Enrique Sandoval','Calle Constitución #106 Zona Centro','618 196 1967','31','6','Enrique792@gmail.com','31Enrique15406');
insert into Empleados values('Theresa Gonzalez','Calle 55 # 1338  Centro','791 937 1167','58','7','Theresa819@gmail.com','58Theresa19996');
insert into Empleados values('Richard Chase','Calle Juarez #5 Fracc. Las Mercedes','555 583 2226','54','1','Richard815@gmail.com','54Richard9802');
insert into Empleados values('Patricia Anderson','Calle Díaz Ordaz #8 col. Obraje','559 358 5922','37','2','Patricia798@gmail.com','37Patricia899');
insert into Empleados values('Lisa Reid','Marina #20, Marina','669 293 2569','34','3','Lisa795@gmail.com','34Lisa5918');
insert into Empleados values('Charles Molina','Calle Pino 789 col. Bosques','333 585 2235','57','4','Charles818@gmail.com','57Charles14535');
insert into Empleados values('Tracy Rojas','Calle Agustin #55 int 1 Zona SUR','625 395 6522','52','5','Tracy813@gmail.com','52Tracy11836');
