create database test50
use test50

create table Employees(
Id int identity(1,1),
Empname varchar(30),
salary decimal(10,2)
)

alter table Employees
add Department varchar(50)

alter table Employees 
drop column salary

--i searched for this cause i didn't know it
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN'

create table Projects(
Projectid int primary key identity(1,1),
Projectname varchar(50)
)

alter table Employees
add primary key (Id)

alter table Employees
add unique (Empname)

create table Customers(
Customerid int primary key identity(1,1),
Firstname varchar(20),
Lastname varchar(20),
Email varchar(30),
Customerstatus varchar(10)
)

alter table Customers
add unique (Firstname, Lastname)

create table Orders(
Orderid int primary key identity(1,1),
Customerid int references Customers(Customerid),
Orderdate datetime,
Totalamount decimal(10,2)
)

alter table Orders
add check (Totalamount > 0)

create schema Sales

alter schema Sales 
transfer dbo.Orders

EXEC sp_rename 'Sales.Orders', 'SalesOrders'


