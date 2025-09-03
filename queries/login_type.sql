with first_login_in_period as (
    select
        *,
        rank() over (partition by member_id order by interaction_date) as rank
    from transformed_layer.amazon.vw_monthly_engagement_extract
    where qyr = '{{qyr}}'
    and interaction_type in ('SSO','Login')
)

select
    case
        when login_number = 1 then 'New Members'
        else 'Returning Members'
    end as login_type,
    report_month,
    count(distinct member_id) as member_count
from first_login_in_period
where rank = 1
group by login_type, report_month
order by login_type, report_month