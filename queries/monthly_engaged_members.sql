WITH base AS (
  -- All months, all members (deduped at month level)
  SELECT DISTINCT
         DATE_TRUNC('month', report_month) AS m,
         member_id
  FROM transformed_layer.amazon.vw_monthly_engagement_extract
),
quarter_months AS (
  -- Only the months you want to display
  SELECT DISTINCT
         DATE_TRUNC('month', report_month) AS report_month
  FROM transformed_layer.amazon.vw_monthly_engagement_extract
  WHERE qyr = '{{qyr}}'
),
window_members AS (
  -- For each display month, include members seen in that month or the prior 2 months
  SELECT
    qm.report_month,
    b.member_id
  FROM quarter_months qm
  JOIN base b
    ON b.m BETWEEN ADD_MONTHS(qm.report_month, -2) AND qm.report_month
)
SELECT
  month(report_month) as month,
  COUNT(DISTINCT member_id) AS engaged_member_count
FROM window_members
GROUP BY report_month
ORDER BY report_month;