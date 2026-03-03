SELECT a.area_id,
    a.area_name,
    round(avg(v.compensation_from)::numeric, 2) AS avg_compensation_from,
    round(avg(v.compensation_to)::numeric, 2) AS avg_compensation_to,
    round(
        avg((v.compensation_from + v.compensation_to) / 2)::numeric,
        2)
    AS avg_compensation_from_and_to
    FROM areas a
    LEFT JOIN vacancies v ON a.area_id = v.area_id
WHERE v.compensation_from is not null
    AND v.compensation_to is not null
GROUP BY a.area_id,
    a.area_name
ORDER BY a.area_id;
