select
    plan_year,
    total_number_of_switches,
    total_member_savings,
    total_plan_savings,
    total_savings,
    total_fee_amount,
    round(roi, 2) as return
from transformed_layer.amazon.vw_customer_roi_period_data_with_labels_cs
where roi_period_start_date = concat('{{report_year}}','-01-01')
order by sort_order