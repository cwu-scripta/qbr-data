select
    member_id,
    switch_id,
    strategy,
    member_savings,
    plan_savings,
    total_savings,
    drug_a_name,
    drug_a_strength,
    drug_a_form,
    drug_b_fill_date,
    drug_b_name,
    drug_b_strength,
    drug_b_form,
    switch_type,
    qyr
from transformed_layer.amazon.vw_realized_savings
where ignore is null
and year(drug_b_fill_date) = '{{report_year}}'
order by drug_b_fill_date