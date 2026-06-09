-- 1. Пользователи
create table users (
  user_id int primary key,
  email varchar(100) unique not null,
  password_hash varchar(255) not null,
  first_name varchar(50),
  last_name varchar(50),
  phone varchar(20),
  registration_date timestamp default current_timestamp
);

-- 2. Категории товаров
create table categories (
  category_id int primary key,
  name varchar(100) not null,
  description text,
  parent_category_id int,
  foreign key (parent_category_id) references categories(category_id)
);

-- 3. Товары
create table products (
  product_id int primary key,
  name varchar(200) not null,
  description text,
  price decimal(12,2) not null,
  stock_quantity int default 0,
  category_id int,
  brand varchar(100),
  model varchar(100),
  created_at timestamp default current_timestamp,
  foreign key (category_id) references categories(category_id)
);

-- 4. Заказы
create table orders (
  order_id int primary key,
  user_id int not null,
  order_date timestamp default current_timestamp,
  total_amount decimal(12,2) not null,
  status varchar(20) default 'pending',
  shipping_address text not null,
  payment_method varchar(20) not null,
  foreign key (user_id) references users(user_id)
);

-- 5. Состав заказа (позиции в заказе)
create table order_items (
  order_item_id int primary key,
  order_id int not null,
  product_id int not null,
  quantity int not null,
  unit_price decimal(12,2) not null,
  foreign key (order_id) references orders(order_id),
  foreign key (product_id) references products(product_id)
);

-- 6. Отзывы
create table reviews (
  review_id int primary key,
  product_id int not null,
  user_id int not null,
  rating int check (rating between 1 and 5),
  comment text,
  review_date timestamp default current_timestamp,
  foreign key (product_id) references products(product_id),
  foreign key (user_id) references users(user_id)
);

-- 7. Скидки и промокоды
create table discounts (
  discount_id int primary key,
  code varchar(50) unique not null,
  discount_type varchar(20) not null,
  value decimal(8,2) not null,
  min_order_amount decimal(12,2),
  valid_from date,
  valid_to date,
  usage_limit int default 1,
  used_count int default 0
);

-- 8. Применение скидок к заказам
create table order_discounts (
  order_discount_id int primary key,
  order_id int not null,
  discount_id int not null,
  applied_amount decimal(12,2) not null,
  foreign key (order_id) references orders(order_id),
  foreign key (discount_id) references discounts(discount_id)
);

-- 9. Доставка
create table shipping (
  shipping_id int primary key,
  order_id int unique not null,
  carrier varchar(100) not null,
  tracking_number varchar(100),
  estimated_delivery_date date,
  actual_delivery_date date,
  status varchar(20) default 'in_warehouse',
  foreign key (order_id) references orders(order_id)
);

-- 10. История изменений цен
create table price_history (
  history_id int primary key,
  product_id int not null,
  old_price decimal(12,2) not null,
  new_price decimal(12,2) not null,
  change_date timestamp default current_timestamp,
  changed_by int,
  foreign key (product_id) references products(product_id),
  foreign key (changed_by) references users(user_id)
);