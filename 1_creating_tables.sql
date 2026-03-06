CREATE DATABASE hh_database;

CREATE TABLE specializations (
    specialization_id serial primary key,
    specialization_name varchar(100) not null
);

CREATE TABLE areas(
    area_id serial primary key,
    area_name varchar(100) not null
);

CREATE TABLE vacancies(
    vacancy_id serial primary key,
    title varchar(200) not null,
    description text,
    specialization_id int references specializations(specialization_id),
    area_id int references areas(area_id),
    compensation_from int,
    compensation_to int,
    created_at timestamp default current_timestamp
);

CREATE TABLE resumes(
    resume_id serial primary key,
    title varchar(200) not null,
    specialization_id int references specializations(specialization_id),
    area_id int references areas(area_id),
    compensation_from int,
    compensation_to int,
    created_at timestamp default current_timestamp
);

CREATE TABLE responses (
    response_id serial primary key,
    vacancy_id int not null references vacancies(vacancy_id) on delete cascade,
    resume_id int not null references resumes(resume_id) on delete cascade,
    created_at timestamp default current_timestamp
);

ALTER TABLE responses
add constraint unique_vacancy_resume unique(vacancy_id,resume_id);
