/*
.What are the most o#ptimal skill for Data Engineers - balancing both demand and salary?
	. Create a ranking column that combines demand count and mediann salary to identify the most valuable skill
	. Focus only on remote Data Engineering positions with specified annual salaries.
	. WHY
This approach highlights skills that balance market demand and financial reward.
It weighs more skills appropriately, rather than letting rare outlier skills distort the results.

*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*))), 0) AS ranking_score
FROM
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
    AND jpf.job_work_from_home = TRUE
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*) > 100
ORDER BY
    ranking_score DESC
LIMIT 25;

┌────────────┬───────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ ln_demand_count │ ranking_score │
│  varchar   │    double     │     double      │    double     │
├────────────┼───────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │             5.3 │      968335.0 │
│ python     │      135000.0 │             7.0 │      949404.0 │
│ aws        │      137320.0 │             6.7 │      914983.0 │
│ sql        │      130000.0 │             7.0 │      913666.0 │
│ airflow    │      150000.0 │             6.0 │      893376.0 │
│ spark      │      140000.0 │             6.2 │      870883.0 │
│ snowflake  │      135500.0 │             6.1 │      824141.0 │
│ kafka      │      145000.0 │             5.7 │      823129.0 │
│ azure      │      128000.0 │             6.2 │      788904.0 │
│ java       │      135000.0 │             5.7 │      771354.0 │
│ scala      │      137290.0 │             5.5 │      756387.0 │
│ kubernetes │      150500.0 │             5.0 │      751060.0 │
│ git        │      140000.0 │             5.3 │      747255.0 │
│ databricks │      132750.0 │             5.6 │      741209.0 │
│ redshift   │      130000.0 │             5.6 │      729707.0 │
│ gcp        │      136000.0 │             5.3 │      717824.0 │
│ hadoop     │      135000.0 │             5.3 │      713916.0 │
│ nosql      │      134415.0 │             5.3 │      707385.0 │
│ pyspark    │      140000.0 │             5.0 │      703343.0 │
│ docker     │      135000.0 │             5.0 │      670925.0 │
│ mongodb    │      135750.0 │             4.9 │      666893.0 │
│ go         │      140000.0 │             4.7 │      661834.0 │
│ r          │      134775.0 │             4.9 │      659097.0 │
│ github     │      135000.0 │             4.8 │      653965.0 │
│ bigquery   │      135000.0 │             4.8 │      649645.0 │
├────────────┴───────────────┴─────────────────┴───────────────┤
│ 25 rows                                            4 columns │
└──────────────────────────────────────────────────────────────┘
/*
- Terraform tops the list with a very high median salary of 184,000 and a strong demand factor, giving it the highest ranking score
- Python and AWS follow closely, both with high median salaries and strong demand, making them highly valuable skills for remote Data Engineers.
- SQL, Airflow, Spark, Snowflake, Kafka, Azure, Java, Scala, Kubernetes, Git, Databricks, Redshift, GCP, Hadoop, NoSQL, PySpark, Docker, MongoDB, Go, R, GitHub, and BigQuery also rank highly, indicating that they are in demand and offer good salaries for remote Data Engineers.
- Overall, the results suggest that skills related to cloud platforms, data processing frameworks, and modern data tools are particularly valuable for remote Data Engineers, balancing both demand and salary effectively.
*/