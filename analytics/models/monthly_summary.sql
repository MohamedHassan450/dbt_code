{{ config(materialized= 'table') }}

With totals AS
(
    SELECT
        month,
        SUM(postings) AS total_postings
    FROM {{ ref('job_per_month') }}
    GROUP BY month
),
remote AS
(
    SELECT
        DATE_TRUNC('month',search_date) AS month,
        COUNT(*) AS remote_postings
    FROM {{ ref('job_postings') }}
    WHERE job_work_from_home = true
    GROUP BY month
)
SELECT
    month,
    total_postings,
    remote_postings,
    ROUND(100.0 * remote_postings / total_postings, 1) AS pct_remote
FRom totals
JOIN remote USING (month)