select
    case
        when engagement_source = 'Member Success' then 'MS Outreach'
        when interaction_type in ('SSO', 'Login') then 'Login'
        else interaction_type
    end as member_category,
    qyr,
    count(distinct member_id) as member_count
from transformed_layer.amazon.vw_monthly_engagement_extract
where (
    qyr in ('{{qyr}}',
        case
            when cast(substr('{{qyr}}', 2, 1) as int) = 1 then concat('Q4 ',cast(right('{{qyr}}', 4) as int) -1)
            else concat('Q',cast(SUBSTR('{{qyr}}', 2, 1) as int)-1,' ', right('{{qyr}}', 4))
        end
))
group by member_category, qyr
order by member_category, qyr;