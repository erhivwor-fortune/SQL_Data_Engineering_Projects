/* QUESTIONS
1. What are the most in-demanding skill for Data Engineers?
	. Identify the top 10 in-demand skill for data engineers.
	. Focus on remote job postings
	. Why
	Retrieve the top 10 skills with the highest demand in the remote job market,
	providing insights into the most valuable skills for data engineers seeking remote work.
*/`
SELECT
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short ILIKE '%data engineer%'
AND jpf.job_work_from_home = TRUE
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*
The table shows the ten most demanded technical skills based on how often they appear in job postings. 
SQL and Python are the most requested skills, each appearing around thirty eight thousand times, 
which shows they are the core technologies required for working with data. 

Cloud platforms are also very important, with AWS appearing over twenty four thousand times and Azure close to nineteen thousand times, 
indicating that many companies run their data systems in the cloud.

Big data technologies are strongly represented as well. 
Spark appears more than seventeen thousand times, which reflects its role in large scale data processing. 
Airflow appears over thirteen thousand times, showing the importance of workflow orchestration for managing data pipelines. 
Modern data platforms such as Snowflake and Databricks also appear frequently, 
suggesting that many organizations rely on these systems for data warehousing and analytics.

Programming and streaming technologies remain relevant too. 
Java appears nearly ten thousand times and Kafka appears just over nine thousand times, 
highlighting their role in building data infrastructure and real time data pipelines. 

Overall, the results show that employers are looking for a mix of strong SQL and Python skills 
combined with knowledge of cloud platforms, big data tools, and modern data platforms.
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        38368 │
│ python     │        38117 │
│ aws        │        24514 │
│ azure      │        18707 │
│ spark      │        17591 │
│ airflow    │        13395 │
│ snowflake  │        11781 │
│ databricks │        10962 │
│ java       │         9993 │
│ kafka      │         9315 │
├────────────┴──────────────┤
│ 10 rows         2 columns │
└───────────────────────────┘
*/