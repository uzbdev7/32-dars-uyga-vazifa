-- test uchun...
CREATE TYPE user_job AS ENUM ('direktor','buxgalter','dizayner','marketolog','dasturchi');

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    role user_job,
    salary REAL,
    birthday DATE
);

INSERT INTO employees (name,role,salary,birthday) VALUES
('Mengilov Axrorbek','dasturchi',5000,'2005-07-05'),
('Alimov Bexruz','marketolog',4500,'2000-01-01'),
('Sayidov Nurillo','dizayner',3000,'2006-04-09'),
('Shodiyeva Maxliyo','direktor',8000,'2008-07-07'),
('Botirov Kamol','buxgalter',6000,'2004-05-25');

SELECT * from employees;

CREATE TABLE tournaments (

    id INTEGER not null,
    tournament_name VARCHAR(100) not null,
    start_date DATE not null,
    end_date DATE not null,
    status VARCHAR(20) not null
)

select now();



