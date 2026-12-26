insert into public.hw13_products (product_id, product_code, product_name, category, unit_price)
values (1,'P009','Quần','Thời trang',100000);
--SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_pkey" Detail: Key (product_id)=(1) already exists.
select * from public.hw13_products
order by product_id asc;
insert into public.hw13_products (product_id, product_code, product_name, category, unit_price)
values (9,'P003','Quần','Thời trang',100000);
--SQL Error [23505]: ERROR: duplicate key value violates unique constraint "hw13_products_product_code_key" Detail: Key (product_code)=(P003) already exists.
select * from public.hw13_products
order by product_id asc;
insert into public.hw13_products (product_id, product_code, product_name, category, unit_price)
values (9,'P009',NULL,'Thời trang',100000);
--SQL Error [23502]: ERROR: null value in column "product_name" of relation "hw13_products" violates not-null constraint
select * from public.hw13_products
order by product_id asc;
insert into public.hw13_products (product_id, product_code, product_name, category, unit_price)
values (9,'P009','Quần','Thời trang',-1);
--SQL Error [23514]: ERROR: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"
select * from public.hw13_products
order by product_id asc;