create table app_user (
    id            bigserial primary key,
    username      varchar(60)  not null unique,
    password_hash varchar(100) not null,     -- BCrypt takes 60 characters
    enabled       boolean      not null default true
);

create table user_role (
    user_id bigint      not null references app_user (id),
    role    varchar(20) not null,
    primary key (user_id, role)
);

-- two users: hashes for user123 and admin123
insert into app_user (username, password_hash) values
    ('user',  '$2a$10$pAb9cYNgtBhEdLusi.3qB.vO9/WeWlBIR//n1d0BsHTgrwMEEWUW6'),   -- inserting hashes from the Task 2.2
    ('admin', '$2a$10$n1t7k/1BLIZKfkYVHsyNKuB9jqW2C1xeVCl3rCe.R4ZbJHGydVP/O');
 
insert into user_role (user_id, role)
    select id, 'USER'  from app_user;
insert into user_role (user_id, role)
    select id, 'ADMIN' from app_user where username = 'admin';