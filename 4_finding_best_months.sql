SELECT to_char(created_at, 'YYYY-MM') AS month,
    count(*) AS count,
    'vacancies' AS type
FROM vacancies
GROUP BY to_char(created_at, 'YYYY-MM')
ORDER BY count DESC
LIMIT 1;

SELECT to_char(created_at, 'YYYY-MM') AS month,
    count(*) AS count,
    'resumes' AS type
FROM resumes
GROUP BY to_char(created_at, 'YYYY-MM')
ORDER BY count DESC
LIMIT 1;
