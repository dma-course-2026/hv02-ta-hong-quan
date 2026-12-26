select
    current_database() as database_name,
    current_user as user_name,
    version() as postgresql_version;
CREATE TABLE public.product_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    category_description TEXT NOT NULL
);

INSERT INTO public.product_categories (category_id, category_name, category_description)
VALUES
    (1, 'Thời trang', 'Quần áo và phụ kiện'),
    (2, 'Văn phòng phẩm', 'Đồ dùng học tập và làm việc'),
    (3, 'Gia dụng', 'Đồ dùng trong nhà');

CREATE TABLE public.dml_products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES public.product_categories (category_id),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    note TEXT
);

INSERT INTO public.dml_products
    (product_id, product_name, category_id, unit_price, stock_quantity, note)
VALUES
    (1, 'Áo', 1, 100000, 5, NULL),
    (2, 'Túi', 1, 150000, 0, 'Mẫu mới'),
    (3, 'Bút', 2, 10000, 10, NULL),
    (4, 'Sổ', 2, 30000, 8, 'Bìa cứng'),
    (5, 'Mũ', 1, 80000, 3, NULL);
create table public.stock_receipts(
    receipt_id integer primary key,
    product_id integer not null references public.dml_products(product_id),
    received_on date not null,
    quantity integer not null check(quantity>0)
);
insert into stock_receipts (receipt_id, product_id, received_on, quantity)
values
    (101,1,'2026-01-05',6),
    (102,1,'2026-01-08',4),
    (103,3,'2026-01-07',10),
    (104,4,'2026-01-08',8),
    (105,4,'2026-01-09',2);
select * from public.stock_receipts;
select * from public.stock_receipts
where receipt_id=102;
update public.stock_receipts
set quantity=5
where receipt_id=102;
select * from public.stock_receipts
where receipt_id=102;
select * from public.stock_receipts
where receipt_id=105;
delete from public.stock_receipts
where receipt_id=105;
select * from public.stock_receipts
order by receipt_id asc;
select * from public.stock_receipts
order by received_on desc, receipt_id desc limit 2;
select s.receipt_id, s.received_on, d.product_name, s.quantity, p.category_description from public.stock_receipts as s
inner join public.dml_products as d
    on d.product_id = s.product_id
inner join public.product_categories as p
    on p.category_id = d.category_id
order by s.receipt_id asc;
select d.product_id, d.product_name, s.receipt_id, s.received_on from public.dml_products as d
left join public.stock_receipts as s
    on d.product_id = s.product_id
order by d.product_id asc, s.receipt_id asc;
select d.product_id, d.product_name from public.dml_products as d
left join public.stock_receipts as s
    on d.product_id = s.product_id
where s.receipt_id is null
order by d.product_id asc;