select
    month(report_month) as month,
    count(distinct member_id) as mem_w_opp_count
from transformed_layer.amazon.vw_opportunities
where qyr = '{{qyr}}'
group by report_month
order by report_month