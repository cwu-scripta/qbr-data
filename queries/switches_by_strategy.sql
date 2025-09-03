select
    strategy,
    count(distinct switch_id) as switch_count,
    sum(member_savings) as member_savings,
    sum(plan_savings) as plan_savings,
    sum(total_savings) as total_savings
from transformed_layer.amazon.vw_realized_savings
where ignore is null
and qyr = '{{qyr}}'
group by strategy
order by strategy;