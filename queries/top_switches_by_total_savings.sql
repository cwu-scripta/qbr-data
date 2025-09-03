-- doesn't work yet
select
    drug_a_name,
    drug_b_name,
    strategy,
    count(*) as switches,
    count(distinct member_id) as members,
    sum(member_savings) as member_savings,
    sum(plan_savings) as plan_savings,
    sum(total_savings)/count(*) as savings_per_switch,
    sum(total_savings) as total_savings
from df_switches
group by drug_a_name, drug_b_name, strategy
order by total_savings desc
limit 30