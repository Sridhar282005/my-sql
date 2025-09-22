create database sri;
#task 3
select * from sri.customers
where city = 'north kyle';
select productname,caegory from sri.products
where category = 'fruits'

#task 4

CREATE TABLE customer (
    customerid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(30) UNIQUE,
    age INT NOT NULL CHECK(age > 18),
    gender VARCHAR(20),
    city VARCHAR(30),
    state VARCHAR(30),
    country VARCHAR(20)
);

#task6
select * from sri.products;
update sri.products
set stockQuantity = 100
where productid ="2aa28375-c563-41b5-aa33-8e2c2e0f4db9";
set sql_safe_updates=0;

#task7 
delete from sri.suppliers
where city = 'north kyle';

#task8
alter table sri.reviews
add check (rating >=1 and rating <=5) ;

alter table sri.customers
modify  primemember varchar(50)
default 'no';

#task9
select * from sri.orders
WHERE orderdate > 2024-01-01;

select productid,avg(rating) as avg_rating 
from sri.reviews
group by Productid
having avg (rating)>4;

select * ,(quantity*unitprice) as totalsales,
rank()over (partition by productid order by (quantity*unitprice)desc) as grade 
from sri.order_details;

#task10
# Calculate each customer's total spending.

select name, taotal,
rank() over (order by total desc) as rank_list
from(
select.name, sum(b.orderamout + b.deliveryfe) as total
from customer as a
inner join orders as b on a.customerid = b.customerid
group by a.name 
) as sub;

#Rank customers based on their spending

select a.name,sum(b.orderamount+b.deliveryfee) as total,
rank() over(order by sum(b.orderamount+b.deliveryfee) desc)as rank_list
from customers as a
inner join orders as b
on a.customerid=b.customerid
group by a.name;


#Identify customers who have spent more than ₹5,000.select * from project.customers;

select *,(orderamount+deliveryfee) as spent from sri.orders
where (orderamount+deliveryfee)>5000;

#task11
 select a.orderid,b.productid,b.quantity,b.unitprice,b.discount,
((quantity*unitprice)-discount) as revenue from orders as a
inner join order_details as b
on a.orderid=b.orderid;

select supplierid,productname,stockquantity from products
where stockquantity>0;

#task 12
create table categories (
categoryid int primary key,
categoryname varchar(50),
subcategoryname varchar(50)); 

 select * from sri.categories;
 
 #task13
select productname,revenue from
(select a.productname,sum(b.quantity*b.unitprice) as revenue 
from products as a
inner join order_details as b
on a.productid=b.productid
group  by a.productid,a.productname
order by revenue desc limit 3)
as top3product; 

select customerid,name from customers
where customerid not in (select distinct customerid from orders);

#task14
select city,count(primemember)from customers
group by city;

select distinct a.category,count(b.orderid) from
products as a inner join order_details as b
group by a.category
order by count(b.orderid) desc
limit 3;