select * from categoria
select * from cliente
select * from detalle
select * from Empleados
select * from factura
select * from producto
select * from sucursales

[cliente](
	[id_cliente] [int] NOT NULL,
	[nombre] [text] NOT NULL,
	[apellido] [text] NOT NULL,
	[direccion] [text] NOT NULL,
	[fec_nac] [date] NOT NULL,
	[telefono] [int] NOT NULL,
	[email] [text] NOT NULL,)

[categoria](
	[id_categoria] [int] NOT NULL,
	[nombre] [text] NOT NULL,
	[descripcion] [text] NOT NULL,)

[detalle](
	[id_detalle] [int] NOT NULL,
	[id_producto] [int] NOT NULL,
	[cantidad] [int] NOT NULL,
	[precio] [int] NOT NULL,)

[factura](
	[id_factura] [int] NOT NULL,
	[id_cliente] [int] NOT NULL,
	[fecha] [date] NULL,
	[id_detalle] [int] NOT NULL,)

[producto](
	[id_producto] [int] NOT NULL,
	[nombre] [text] NOT NULL,
	[precio] [int] NOT NULL,
	[stock] [int] NOT NULL,
	[id_categoria] [int] NOT NULL,)

========================================================0

Seleccionar los clientes del año 2021 en base a la fecha de la factura.

select 
a.*
from cliente as a
where a.id_cliente in(
select b.id_cliente
from factura as b
where year(b.fecha)='2021')

=============================================================================================================================

Seleccionar los clientes de 2022 (hasta el momento) en base a la fecha de la factura.

select 
a.*
from cliente as a
where a.id_cliente in(
select b.id_cliente
from factura as b
where year(b.fecha)='2022')

=============================================================================================================================

Seleccionar los clientes de diciembre de 2021.

select 
a.*
from cliente as a
where a.id_cliente in(
select b.id_cliente
from factura as b
where year(b.fecha)='2021'
and month(b.fecha)='12')
=============================================================================================================================

¿Qué compras han realizado los siguientes clientes?:
Valentina Anastasia Huerta Corral
Zayra Manuela Gómez López
Dante Eduardo Dolores Meza
Ana Maribel Cedillo Núñez 
Rodrigo Ismael Silva Ugarte


select 
concat(a.nombre,'',a.apellido) as nombrecompleto,
--b.id_factura,b.id_detalle,
--c.id_producto,
d.nombre
from cliente as a
inner join factura as b
	on(a.id_cliente=b.id_cliente)
inner join detalle as c
	on(b.id_detalle=c.id_detalle)
inner join producto as d
	on(c.id_producto=d.id_producto)
where (convert(varchar(max),a.nombre)='Valentina Anastasia' and convert(varchar(max),a.apellido)='Huerta Corral') 
or (convert(varchar(max),a.nombre)='Zayra Manuela' and convert(varchar(max),a.apellido)='Gómez López') 
or (convert(varchar(max),a.nombre)='Dante Eduardo' and convert(varchar(max),a.apellido)='Dolores Meza') 
or (convert(varchar(max),a.nombre)='Ana Maribel' and convert(varchar(max),a.apellido)='Cedillo Núñez') 
or (convert(varchar(max),a.nombre)='Rodrigo Ismael' and convert(varchar(max),a.apellido)='Silva Ugarte') 

=============================================================================================================================
Seleccionar el producto que más ventas ha tenido.


select top 2 d.ventas,d.nombre
from (
	select 
	sum(c.cantidad) as ventas,cast(d.nombre as varchar(max)) as nombre
	from factura as b
	inner join detalle as c
		on(b.id_detalle=c.id_detalle)
	inner join producto as d
		on(c.id_producto=d.id_producto)
	group by cast(d.nombre as varchar(max))
) as d
order by d.ventas desc

=============================================================================================================================

¿Qué producto tienen más cantidad en stock?

select top 1 * 
from producto
order by stock desc


=============================================================================================================================

Ordenar, de la más antigua a la más reciente, las compras que ha habido en la tienda.

--tuve que modificar la tabla de factura para agregar un campo

drop table factura

CREATE TABLE factura(
	id_factura int NOT NULL,
	id_cliente int NOT NULL,
	fecha date NULL,
	id_detalle int NOT NULL,
	id_sucursal int not null
PRIMARY KEY CLUSTERED 
(
	[id_factura] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]


INSERT factura VALUES (1, 9, CAST(N'2021-12-22' AS Date), 1,1);
INSERT factura VALUES (2, 9, CAST(N'2021-10-11' AS Date), 2,2);
INSERT factura VALUES (3, 4, CAST(N'2021-12-07' AS Date), 3,3);
INSERT factura VALUES (4, 4, CAST(N'2021-08-24' AS Date), 4,4);
INSERT factura VALUES (5, 1, CAST(N'2021-09-24' AS Date), 5,5);
INSERT factura VALUES (6, 1, CAST(N'2022-01-08' AS Date), 6,6);
INSERT factura VALUES (7, 0, CAST(N'2022-01-01' AS Date), 7,7);
INSERT factura VALUES (8, 0, CAST(N'2021-12-28' AS Date), 8,1);
INSERT factura VALUES (9, 3, CAST(N'2022-01-11' AS Date), 9,2);
INSERT factura VALUES (10, 3, CAST(N'2022-01-16' AS Date), 10,3);
INSERT factura VALUES (11, 2, CAST(N'2021-07-13' AS Date), 11,4);
INSERT factura VALUES (12, 2, CAST(N'2022-01-05' AS Date), 12,5);
INSERT factura VALUES (13, 6, CAST(N'2022-01-12' AS Date), 13,6);
INSERT factura VALUES (14, 6, CAST(N'2021-12-22' AS Date), 14,7);
INSERT factura VALUES (15, 5, CAST(N'2021-11-18' AS Date), 15,1);
INSERT factura VALUES (16, 5, CAST(N'2022-01-09' AS Date), 16,2);
INSERT factura VALUES (17, 7, CAST(N'2021-10-12' AS Date), 17,3);
INSERT factura VALUES (18, 7, CAST(N'2021-12-30' AS Date), 18,4);
INSERT factura VALUES (19, 8, CAST(N'2022-01-17' AS Date), 19,5);
INSERT factura VALUES (20, 8, CAST(N'2021-12-21' AS Date), 20,6);
INSERT factura VALUES (21, 26, CAST(N'2021-10-08' AS Date), 21,7);
INSERT factura VALUES (22, 30, CAST(N'2022-01-19' AS Date), 22,1);
INSERT factura VALUES (23, 31, CAST(N'2021-07-16' AS Date), 23,2);
INSERT factura VALUES (24, 35, CAST(N'2021-09-23' AS Date), 24,3);
INSERT factura VALUES (25, 25, CAST(N'2021-06-14' AS Date), 25,4);
INSERT factura VALUES (26, 29, CAST(N'2021-08-19' AS Date), 26,5);
INSERT factura VALUES (27, 27, CAST(N'2021-11-10' AS Date), 27,6);
INSERT factura VALUES (28, 24, CAST(N'2022-01-22' AS Date), 28,7);
INSERT factura VALUES (29, 26, CAST(N'2022-01-11' AS Date), 29,1);
INSERT factura VALUES (30, 36, CAST(N'2022-01-04' AS Date), 30,2);
INSERT factura VALUES (31, 12, CAST(N'2021-12-07' AS Date), 31,3);
INSERT factura VALUES (32, 14, CAST(N'2022-01-06' AS Date), 32,4);
INSERT factura VALUES (33, 24, CAST(N'2022-01-03' AS Date), 33,5);
INSERT factura VALUES (34, 17, CAST(N'2021-11-11' AS Date), 34,6);
INSERT factura VALUES (35, 31, CAST(N'2021-11-16' AS Date), 35,7);
INSERT factura VALUES (36, 36, CAST(N'2022-01-10' AS Date), 36,1);
INSERT factura VALUES (37, 23, CAST(N'2021-11-17' AS Date), 37,2);
INSERT factura VALUES (38, 29, CAST(N'2022-01-03' AS Date), 38,3);
INSERT factura VALUES (39, 26, CAST(N'2021-12-14' AS Date), 39,4);
INSERT factura VALUES (40, 18, CAST(N'2022-01-20' AS Date), 40,5);

select id_sucursal,fecha,id_factura 
from factura
order by fecha

=============================================================================================================================

Ordenar alfabéticamente los nombres de todos los clientes de la tienda.

select 
distinct a.id_cliente,
concat(a.nombre,' ',a.apellido) as NombreCompleto,
concat(b.id_sucursal,' ',c.Nombre_sucursal) as NombreTienda
from cliente as a
inner join factura as b
	on(a.id_cliente=b.id_cliente)
inner join sucursales as c
	on(b.id_sucursal=c.Numero_sucursal)
order by NombreCompleto


=============================================================================================================================

Seleccionar cuáles productos pertenecen a cada categoría: 
Falda 
Pantalón 
Chamarra
Zapatos 
Accesorios

select 
a.nombre,
a.id_categoria,
b.nombre
from producto as a
inner join categoria as b
	on(a.id_categoria=b.id_categoria)
where cast(b.nombre as varchar(max)) in('Falda','Pantalón','Chamarra','Zapatos','Accesorios')
order by cast(b.nombre as varchar(max)),cast(a.nombre as varchar(max))

=============================================================================================================================

Seleccionar los encargados de las sucursales de la tienda Akira’s Boutique

select 
Numero_sucursal,Nombre_sucursal,Nombre_persona_encargada_sucursal
from sucursales

=============================================================================================================================

Seleccionar los empleados que trabajan en la sucursal de Akira’s Boutique: Constitución 

select 
a.Numero_sucursal,a.Nombre_sucursal,
b.Nombre_empledado
from sucursales as a
inner join Empleados as b
	on(a.Numero_sucursal=b.Sucursal_asignada)
where a.Numero_sucursal=6

=============================================================================================================================

¿Qué clientes son mayores de 30 años? 

select  
concat(nombre,'',apellido) as nombrecompleto,
fec_nac,
datediff(year,fec_nac, GETDATE()) as edad
from cliente
where datediff(year,fec_nac, GETDATE())>=30
order by fec_nac desc
