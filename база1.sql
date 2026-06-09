-- Таблица сотрудников
create table employees (
  employee_id int primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  position varchar(100),
  hire_date date,
  department_id int
);

-- Таблица отделов
create table departments (
  department_id int primary key,
  department_name varchar(100) not null,
  manager_id int
);

-- Таблица проектов
create table projects (
  project_id int primary key ,
  project_name varchar(200) not null,
  start_date date,
  end_date date,
  budget decimal(15,2)
);

-- Таблица назначений сотрудников на проекты
create table employee_projects (
  assignment_id int primary key,
  employee_id int,
  project_id int,
  role varchar(100),
  hours_worked int,
  foreign key (employee_id) references employees(employee_id),
  foreign key (project_id) references projects(project_id)
);

-- Таблица зарплат
create table salaries (
  salary_id int primary key,
  employee_id int,
  amount decimal(12,2) not null,
  effective_date date,
  foreign key (employee_id) references employees(employee_id)
);

-- Таблица контактов сотрудников
create table contacts (
  contact_id int primary key,
  employee_id int,
  email varchar(100),
  phone varchar(20),
  address text,
  foreign key (employee_id) references employees(employee_id)
);

-- Заполняем данными
insert into departments (department_name, department_id) values
('IT', 1),
('Финансы', 2),
('Маркетинг', 3);

insert into employees (first_name, last_name, position, hire_date, employee_id) values
('Алексей', 'Смирнов', 'Разработчик', '2023-01-15', 1),
('Елена', 'Ковалева', 'Бухгалтер', '2022-03-10', 2),
('Дмитрий', 'Орлов', 'Маркетолог', '2023-06-20', 3);

insert into projects (project_id, project_name, start_date, end_date, budget) values
(1, 'Веб‑платформа', '2024-01-01', '2024-12-31', 500000.00),
(2, 'Финансовый отчёт', '2024-02-01', '2024-08-31', 200000.00);

insert into employee_projects (assignment_id, project_id, role, hours_worked) values
(1, 1, 'Ведущий разработчик', 800),
(2, 2, 'Главный бухгалтер', 600);

insert into salaries (salary_id, amount, effective_date) values
(1, 80000.00, '2024-01-01'),
(2, 65000.00, '2024-01-01');

insert into contacts (contact_id, email, phone, address) values
(1, 'a.smirnov@company.com', '+7 (999) 123-45-67', 'г. Москва, ул. Ленина, д. 10'),
(2, 'e.kovaleva@company.com', '+7 (999) 234-56-78', 'г. Санкт‑Петербург, пр. Невский, д. 25');