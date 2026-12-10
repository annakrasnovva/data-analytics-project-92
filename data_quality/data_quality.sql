--проверка продаж > 1 у одного клиента в первый день
select
customer_id,
min(sale_date),
count(*)
from sales s
group by 1
having count(*) > 1
order by 1,2

--проверка наличия бесплатных и платных товаров в первый день покупки клиентов
with min_dates as (
select
customer_id,
min(sale_date) as first_date
from sales
group by 1
having count(*)>1
)

select
md.*,
count(*) filter (where p.price = 0) as zero_price,
count(*) filter (where p.price > 0) as positive_price
from min_dates md
left join sales s
  on md.customer_id=s.customer_id and md.first_date=s.sale_date
left join products p
  on s.product_id = p.product_id
group by 1,2
having count(*) filter (where p.price = 0) > 0
and count(*) filter (where p.price > 0) >0
order by 3 desc, 4 desc


--проверка наличия нескольких продавцов у одного клиента в один день
with min_dates as (
select
customer_id,
min(sale_date) as first_date
from sales
group by 1
having count(*)>1
)

select
md.*,
count(*) filter (where p.price = 0) as zero_price,
count(distinct s.sales_person_id) as sellers
from min_dates md
left join sales s
  on md.customer_id=s.customer_id and md.first_date=s.sale_date
left join products p
  on s.product_id = p.product_id
group by 1,2
having count(*) filter (where p.price = 0) > 0
order by 3 desc, 4 desc
