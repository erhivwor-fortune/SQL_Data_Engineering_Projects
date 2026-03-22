/*
What are the most highest paying skills?
	- Calculate the median salary for each skill required in data engineering positions
	- Focus on remote jobs with specified salaries
	- Include skill frrquencies to identify both salary and demand.
	- WHY? Helps identify which skills commands the highest compensation,
	  while also showing  how common those skills are, providing a more complete picture for skill development priorities.
	The median is used instead of the average to reduce the impact of outliers.
*/
SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count
FROM
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
AND jpf.job_work_from_home = TRUE
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 25;

/*
The chart shows the top ten technical skills associated with the highest median salaries for Data Engineers. 
- Kubernetes has the highest median salary at about 150,500.
- Airflow follows closelyat around 150,000. 
- Kafka also ranks highly with a median salary of about 145,000. 
- Spark and PySpark are among the highest paying skills with median salaries around 140,000. 
- Other skills in the top group include Git, AWS, Scala, GCP, and MongoDB, with salaries generally ranging between 136,000 and 140,000.

Overall, the chart shows that higher salaries tend to be associated with skills in distributed systems, 
cloud platforms, and tools used to build and manage large scale data pipelines.
┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ sql        │      130000.0 │        29221 │
│ python     │      135000.0 │        28776 │
│ aws        │      137320.0 │        17823 │
│ azure      │      128000.0 │        14143 │
│ spark      │      140000.0 │        12799 │
│ airflow    │      150000.0 │         9996 │
│ snowflake  │      135500.0 │         8639 │
│ databricks │      132750.0 │         8183 │
│ java       │      135000.0 │         7267 │
│ gcp        │      136000.0 │         6446 │
│ kafka      │      145000.0 │         6415 │
│ scala      │      137290.0 │         6304 │
│ redshift   │      130000.0 │         5737 │
│ hadoop     │      135000.0 │         5447 │
│ pyspark    │      140000.0 │         4898 │
│ git        │      140000.0 │         4641 │
│ power bi   │      120000.0 │         4600 │
│ nosql      │      134415.0 │         4514 │
│ tableau    │      115000.0 │         4402 │
│ docker     │      135000.0 │         4316 │
│ kubernetes │      150500.0 │         4202 │
│ sql server │      120000.0 │         3931 │
│ bigquery   │      135000.0 │         3523 │
│ mongodb    │      135750.0 │         3512 │
│ postgresql │      122500.0 │         3360 │
├────────────┴───────────────┴──────────────┤
│ 25 rows                         3 columns │
└───────────────────────────────────────────┘
*/