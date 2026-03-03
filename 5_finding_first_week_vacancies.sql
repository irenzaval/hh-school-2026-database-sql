SELECT v.vacancy_id,
    v.title,
    count(r.response_id) AS responses_in_first_week
FROM vacancies v
    JOIN responses r ON v.vacancy_id = r.vacancy_id
WHERE r.created_at BETWEEN v.created_at AND(r.created_at + interval '7 days')
GROUP BY v.vacancy_id,
    v.title
HAVING count(r.response_id) > 5
ORDER BY responses_in_first_week DESC;
