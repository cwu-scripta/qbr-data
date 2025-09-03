select
    mee.report_month as period,
    case
        when mee.associated_campaign is null then 'Organic'
        when ke.approx_audience_size between 1 and 500 then 'Micro'
        when ke.approx_audience_size between 500 and 2000 then 'Mini'
        when ke.approx_audience_size between 2000 and 5000 then 'Small'
        when ke.approx_audience_size > 800000 then 'Mega'
    end as driver,
    case
        when mee.engagement_source = 'Member Success' then 'MS Outreach'
        when mee.interaction_type in ('SSO','Login') then 'Login'
        else mee.interaction_type
    end as metric,
    count(distinct member_id) as value
from transformed_layer.amazon.vw_monthly_engagement_extract mee
left join transformed_layer.amazon.key_events ke
    on mee.associated_campaign_id = ke.id
where interaction_type <> 'Switch to Drug B'
group by period, driver, metric
order by period, driver, metric;