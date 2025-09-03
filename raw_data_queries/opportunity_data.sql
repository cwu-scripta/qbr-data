-- query not in use in this project
select *
from transformed_layer.amazon.vw_opportunities
where qyr = '{{qyr}}'
  and report_month = (
      select max(report_month)
      from transformed_layer.amazon.vw_opportunities
      where qyr = '{{qyr}}'
  )
limit 10;