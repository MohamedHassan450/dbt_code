{{ config(materialized= 'table') }}

SELECT
    job_location,
    COUNT(*) AS total_posts
FROM {{ ref('job_postings') }}
GROUP BY job_location
ORDER BY total_posts DESC