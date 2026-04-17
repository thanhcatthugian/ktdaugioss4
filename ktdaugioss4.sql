create database kt30pss4;
use kt30pss4;
create table categories(
category_id int primary key auto_increment,
category_name varchar(50) not null
);
create table products (
product_id int primary key auto_increment,
product_name varchar(50) not null,
price decimal(18,2) not null,
stock int not null,
category_id int not null,
foreign key(category_id) references categories (category_id)
);
insert into categories(category_name)
values
('Điện tử'),
('Thời trang');

insert into products(product_name,price,stock,category_id)
values
('iPhone 15',25000000,10,1),
('Samsung S23',20000000,5,1),
('Áo sơ mi nam',500000,50,2),
('Giày thể thao',1200000,20,2);

update products
set price = 26000000
where product_id =1;

update products
set stock = stock +10
where category_id = 1;

delete from products where product_id = 4;
delete from products where price < 1000000;

select * from products;

select * from products where stock >15;

select * from products where price between 1000000 and 25000000;

select * from products where product_name != 'iPhone 15' and stock >0;

select * from products where category_id != 1 and price >500000;