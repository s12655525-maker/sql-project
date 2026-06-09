-- 1. Клиенты
create table clients (
  client_id serial primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  birth_date date,
  phone varchar(20),
  email varchar(100) unique,
  registration_date timestamp default current_timestamp
);

-- 2. Тренеры
create table trainers (
  trainer_id serial primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  specialization varchar(100),
  hire_date date,
  salary numeric(10,2)
);

-- 3. Виды тренировок
create table training_types (
  type_id serial primary key,
  name varchar(100) not null,
  description text,
  duration_minutes int,
  max_participants int
);

-- 4. Расписание тренировок
create table schedule (
  schedule_id serial primary key,
  type_id int not null,
  trainer_id int not null,
  training_date date not null,
  start_time time not null,
  end_time time not null,
  room varchar(50),
  foreign key (type_id) references training_types(type_id),
  foreign key (trainer_id) references trainers(trainer_id)
);

-- 5. Записи на тренировки
create table enrollments (
  enrollment_id serial primary key,
  client_id int not null,
  schedule_id int not null,
  enrollment_date timestamp default current_timestamp,
  status varchar(20) default 'confirmed',
  foreign key (client_id) references clients(client_id),
  foreign key (schedule_id) references schedule(schedule_id)
);

-- добавляем check для статуса записи
alter table enrollments
  add constraint chk_enrollments_status check (status in ('confirmed', 'cancelled', 'completed'));

-- 6. Абонементы
create table memberships (
  membership_id serial primary key,
  client_id int not null,
  type varchar(50) not null,
  start_date date not null,
  end_date date not null,
  price numeric(10,2) not null,
  visits_remaining int,
  foreign key (client_id) references clients(client_id)
);

-- 7. Платежи
create table payments (
  payment_id serial primary key,
  client_id int not null,
  amount numeric(10,2) not null,
  payment_date timestamp default current_timestamp,
  payment_method varchar(20) not null,
  description text,
  foreign key (client_id) references clients(client_id)
);

-- добавляем check для способа оплаты
alter table payments
  add constraint chk_payments_method check (payment_method in ('cash', 'card', 'online'));

-- 8. Измерения клиентов (антропометрия)
create table measurements (
  measurement_id serial primary key,
  client_id int not null,
  measurement_date date default current_date,
  weight numeric(5,2),
  height numeric(4,2),
  waist_circumference numeric(4,1),
  hip_circumference numeric(4,1),
  body_fat_percentage numeric(4,2),
  foreign key (client_id) references clients(client_id)
);