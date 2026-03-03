CREATE INDEX vacancies_area_id_index ON vacancies(area_id); --ускоряет JOIN с таблицей areas и GROUP BY area_id при расчете средних зарплат по регионам

CREATE INDEX vacancies_created_at_index ON vacancies(created_at);--ускоряет группировку вакансий по месяцам для нахождения лучшего месяца

CREATE INDEX resumes_created_at_index ON resumes(created_at); --аналогично с предыдущим для резюме

CREATE INDEX responses_vacancy_created_at ON responses(vacancy_id,created_at);--составной индекс для того, чтобы сначала происходил поиск по вакансиям, а затем диапазон по дате
--такой порядок нужен для более быстрого поиска откликов за первую неделю
