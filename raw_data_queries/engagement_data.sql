select
    qyr,
    member_id,
    interaction_date,
    engagement_source,
    interaction_type,
    interaction_reason
from transformed_layer.amazon.vw_monthly_engagement_extract
where year(interaction_date) = '{{report_year}}'
order by interaction_date