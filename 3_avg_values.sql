SELECT a.area_id,
    a.area_name,
    round(avg(v.compensation_from)::numeric, 2) AS avg_compensation_from,
    round(avg(v.compensation_to)::numeric, 2) AS avg_compensation_to,
    round(
        avg(
             (coalesce(v.compensation_to, v.compensation_from) + 
             coalesce(v.compensation_from, v.compensation_to)) / 2.0
        )::numeric, 2)
      AS avg_compensation_from_and_to
FROM areas a
    LEFT JOIN vacancies v ON a.area_id = v.area_id
GROUP BY a.area_id,
    a.area_name
ORDER BY a.area_id;
