select
    month(report_month) as month,
    count(distinct switch_id) as switch_count,
    sum(member_savings) as member_savings,
    sum(plan_savings) as plan_savings,
    sum(total_savings) as total_savings
from transformed_layer.amazon.vw_realized_savings
where qyr = '{{qyr}}'
and ignore is null
group by report_month
order by report_month