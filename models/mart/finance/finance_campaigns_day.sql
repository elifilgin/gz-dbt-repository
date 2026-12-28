{{ config(materialized= 'view') }}

select 
fnc.* ,
cmp.ads_cost,
cmp.ads_impression,
cmp.ads_click,
fnc.operational_margin - cmp.ads_cost as ads_margin
from  {{ ref ("finance_days")}} as fnc
join {{ ref("int_campaigns_day")}} as cmp on fnc.date_date = cmp.date_date
