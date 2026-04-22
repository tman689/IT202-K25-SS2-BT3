create table customers (
    customer_id int auto_increment primary key,
    name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15)
);

create table orders (
    order_id int auto_increment primary key,
    order_date date default (curdate()),
    total_amount decimal(10,2) not null,
    customer_id int not null,
    foreign key (customer_id) references customers(customer_id)
);
