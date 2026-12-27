
--SQL Advance Case Study


--Q1--BEGIN 1

select distinct d2.state as state
from fact_transactions f
join dim_customer d1
on f.idcustomer = d1.idcustomer
join dim_location d2
on f.idlocation = d2.idlocation
where f.date >= '20050101' and f.date < getdate()	

--Q1--END

--Q2--BEGIN
	
select top 1 d1.state as state
from dim_location d1
join fact_transactions f
on d1.idlocation = f.idlocation
join dim_model d2
on d2.idmodel = f.idmodel
join dim_manufacturer d3
on d3.idmanufacturer = d2.idmanufacturer
where d1.country = 'US'
and d3.manufacturer_name = 'samsung'
group by d1.state
order by sum(f.quantity) desc

--Q2--END

--Q3--BEGIN      
	
select d1.idmodel, d2.zipcode, d2.state, count(f.idmodel) as trans_no
from dim_model d1
join fact_transactions f
on d1.idmodel = f.idmodel
join dim_location d2
on d2.idlocation = f.idlocation
group by d1.idmodel, d2.zipcode, d2.state

--Q3--END

--Q4--BEGIN

select top 1 d1.idmodel, d2.idmanufacturer, d1.unit_price
from dim_model d1
join dim_manufacturer d2
on d1.idmanufacturer = d2.idmanufacturer
order by d1.unit_price asc

--Q4--END

--Q5--BEGIN

with cte as(
select top 5 d1.idmanufacturer, d2.idmodel, sum(f.quantity) as qty
from dim_manufacturer d1
join dim_model d2
on d1.idmanufacturer = d2.idmanufacturer
join fact_transactions f
on f.idmodel = d2.idmodel
group by d1.idmanufacturer, d2.idmodel
order by sum(f.quantity) desc)

select c.idmanufacturer, c.idmodel, avg(f.totalprice) as avg_pr
from cte c
join fact_transactions f
on c.idmodel = f.idmodel
group by c.idmanufacturer, c.idmodel
order by avg(f.totalprice) asc

--Q5--END

--Q6--BEGIN

select d1.customer_name, avg(f.totalprice * f.quantity) as avg_pr
from dim_customer d1
join fact_transactions f
on d1.idcustomer = f.idcustomer
join dim_date d2
on d2.date = f.date
where year(d2.date) = 2009
group by d1.customer_name
having avg(f.totalprice * f.quantity) > 500

--Q6--END
	
--Q7--BEGIN  
	
with cte as(
select d1.idmodel, d1.model_name, d2.year, sum(f.quantity) as tot
from dim_model d1
join fact_transactions f
on d1.idmodel = f.idmodel
join dim_date d2
on d2.date = f.date
where year(d2.date) in(2008, 2009, 2010)
group by d1.idmodel, d1.model_name, d2.year),

cte2 as(
select *, 
dense_rank() over(partition by year order by tot desc) as rnk
from cte)

select idmodel, model_name
from cte2
where rnk <= 5
group by idmodel, model_name
having count(distinct year) = 3	

--Q7--END	
--Q8--BEGIN

with cte as(
select d1.idmanufacturer, d1.manufacturer_name, d3.year, sum(f.totalprice) as tot
from dim_manufacturer d1
join dim_model d2
on d1.idmanufacturer = d2.idmanufacturer
join fact_transactions f
on d2.idmodel = f.idmodel
join dim_date d3
on d3.date = f.date
where year(d3.date) in (2009, 2010)
group by d1.idmanufacturer, d1.manufacturer_name, d3.year),

cte2 as(
select *,
dense_rank() over(partition by year order by tot desc) as rnk
from cte)

select idmanufacturer, manufacturer_name, tot
from cte2
where rnk = 2

--Q8--END
--Q9--BEGIN
	
select d1.idmanufacturer, d1.manufacturer_name
from dim_manufacturer d1
where exists(
select 1
from dim_model d2 
join fact_transactions f
on d2.idmodel = f.idmodel
join dim_date d3
on d3.date = f.date
where d3.year = 2010
and d2.idmanufacturer = d1.idmanufacturer)
and not exists(
select 1
from dim_model d2 
join fact_transactions f
on d2.idmodel = f.idmodel
join dim_date d3
on d3.date = f.date
where d3.year = 2009
and d2.idmanufacturer = d1.idmanufacturer)

--Q9--END

--Q10--BEGIN
	
WITH CTE AS
(
    SELECT
        d1.IDCustomer,
        d1.Customer_Name,
        d2.YEAR,
        AVG(f.TotalPrice * f.Quantity) AS Avg_Spent,
        AVG(CAST(f.Quantity AS DECIMAL(18,2))) AS Avg_Qty
    FROM DIM_CUSTOMER d1
    JOIN FACT_TRANSACTIONS f
        ON d1.IDCustomer = f.IDCustomer
    JOIN DIM_DATE d2
        ON d2.DATE = f.DATE
    GROUP BY
        d1.IDCustomer,
        d1.Customer_Name,
        d2.YEAR
),
Top100 AS
(
    SELECT TOP 100
        IDCustomer
    FROM CTE
    GROUP BY IDCustomer
    ORDER BY SUM(Avg_Spent) DESC
),
CTE2 AS
(
    SELECT
        c.*,
        LAG(Avg_Spent) OVER (
            PARTITION BY c.IDCustomer
            ORDER BY c.YEAR
        ) AS Prev_Avg
    FROM CTE c
    JOIN Top100 t
        ON c.IDCustomer = t.IDCustomer
)
SELECT
    IDCustomer,
    Customer_Name,
    YEAR,
    Avg_Spent,
    Avg_Qty,
    CASE
        WHEN Prev_Avg IS NULL OR Prev_Avg = 0 THEN NULL
        ELSE
            (Avg_Spent - Prev_Avg) * 100.0 / Prev_Avg
    END AS Per_Change
FROM CTE2
ORDER BY IDCustomer, YEAR

--Q10--END
	