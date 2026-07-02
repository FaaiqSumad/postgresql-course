WITH avg_salary AS (
    SELECT * 
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
)

SELECT
    job_title,
    job_location,
    salary_year_avg
FROM 
    avg_salary
WHERE 
    salary_year_avg > 70000 AND
    job_title = 'Data Analyst'
ORDER BY 
    salary_year_avg DESC;
