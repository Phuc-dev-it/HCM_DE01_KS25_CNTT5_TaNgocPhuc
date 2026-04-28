-- tao database
create database salesmanagement;
use salesmanagement;

-- bang product
create table product (
    product_id int primary key auto_increment,
    product_name varchar(255) not null,
    manufacturer varchar(100),
    price decimal(12,2),
    stock int
);

-- bang customer
create table customer (
    customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) unique,
    phone varchar(20),
    address varchar(255)
);

-- bang orders
create table orders (
    order_id varchar(10) primary key,
    order_date date,
    total_amount decimal(12,2),
    customer_id int,
    foreign key (customer_id) references customer(customer_id)
);

-- bang order_detail
create table order_detail (
    id int primary key auto_increment,
    order_id varchar(10),
    product_id int,
    quantity int,
    price decimal(12,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references product(product_id)
);

-- alter
alter table orders add note text;

alter table product change manufacturer nha_san_xuat varchar(100);

-- drop
drop table order_detail;
drop table orders;

-- insert
insert into product (product_name, nha_san_xuat, price, stock) values
('macbook air m2', 'apple', 20000000, 10),
('dell xps 13', 'dell', 18000000, 5),
('hp pavilion', 'hp', 15000000, 8),
('asus rog', 'asus', 25000000, 3),
('lenovo thinkpad', 'lenovo', 17000000, 6);

insert into customer (full_name, email, phone, address) values
('nguyen van a', 'a@gmail.com', '0123', 'hn'),
('tran van b', 'b@gmail.com', null, 'hcm'),
('le van c', 'c@gmail.com', '0456', 'dn'),
('pham van d', 'd@gmail.com', null, 'hp'),
('hoang van e', 'e@gmail.com', '0789', 'ct');

-- update
update product set price = price * 1.1 where nha_san_xuat = 'apple';

-- delete
delete from customer where phone is null;

select * from product where price between 10000000 and 20000000;
select p.product_name from order_detail od join product p on od.product_id = p.product_id where od.order_id = 'dh001';
select c.* from customer c join orders o on c.customer_id = o.customer_id join order_detail od on o.order_id = od.order_id where p.product_name = 'macbook air m2';