select * from public.hw13_products
order by product_id asc;
select product_id, product_name, unit_price, stock_quantity from public.hw13_products
where unit_price>=80000 and stock_quantity>0
order by product_id asc;
select product_id, product_name, unit_price from public.hw13_products
where unit_price>=10000 and unit_price<=100000
order by unit_price desc, product_id asc limit 3;
select product_id, product_name, note from public.hw13_products
where note is null
order by product_id asc;
select product_id, product_name, unit_price, stock_quantity, unit_price*stock_quantity as inventory_value from public.hw13_products
order by product_id asc;
select product_id, product_name, category, stock_quantity from public.hw13_products
where category = 'Văn phòng phẩm' or category = 'Gia dụng' and stock_quantity>0
order by product_id asc;
select product_id, product_name, unit_price, stock_quantity from public.hw13_products
where product_id=1;
update public.hw13_products
set unit_price=12000, stock_quantity=7
where product_id=1;
select product_id, product_name, unit_price, stock_quantity from public.hw13_products
where product_id=1;
select product_id, product_name, stock_quantity, is_active from public.hw13_products
where product_id=2;
update public.hw13_products
set is_active=false
where product_id=2;
select product_id, product_name, stock_quantity, is_active from public.hw13_products
where product_id=2;
select product_id, product_name, stock_quantity from public.hw13_products
where product_id=8;
delete from public.hw13_products
where product_id=8 and stock_quantity=0;
select product_id, product_name, stock_quantity from public.hw13_products
where product_id=8;
alter table public.hw13_products
add column description varchar(200);
select product_id, description from public.hw13_products
order by product_id asc;
alter table public.hw13_products
rename column description to internal_note;
select product_id, internal_note from public.hw13_products
order by product_id asc;
alter table public.hw13_products
drop column internal_note;
select * from public.hw13_products
order by product_id asc;
