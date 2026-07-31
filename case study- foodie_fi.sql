select * from plans

select count(distinct customer_id) from subscriptions;

select extract(month from s.start_date) as mnth, count(plan_name) as cnt_plans
from plans as p
join subscriptions as s
on p.plan_id = s.plan_id
where p.plan_name = 'trial'
group by extract(month from s.start_date)
order by mnth;

select p.plan_name, count(p.plan_name)as total_plans
from plans as p
join subscriptions as s
on p.plan_id = s.plan_id
where s.start_date > '2020-12-31'
group by p.plan_name;

select total_churn_cm *100.0/ total_cm
from
(select count( distinct s.customer_id) as total_cm
from plans as p
join subscriptions as s
on p.plan_id = s.plan_id) as a,
(select count(distinct s.customer_id) as total_churn_cm
from plans as p
join subscriptions as s
on p.plan_id = s.plan_id
where p.plan_name = 'churn') as b;

select 
count(*) as churned_after_trial,
round(count(*) *100.0/(select count(distinct customer_id) from subscriptions),2) as churn_percentage
from                       
(select customer_id, plan_id,
lead(plan_id) over (partition by customer_id order by start_date) as next_plan_id 
from subscriptions) as a
where plan_id = 0 and next_plan_id =4;

select count(distinct customer_id) as annual_upgrades
from subscriptions
where plan_id = 3 
and start_date <= '2020-12-31'