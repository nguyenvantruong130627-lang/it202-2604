create database Book_Worm;
use Book_Worm;

create table authors(
	author_id int primary key auto_increment,
	full_name_author char(255) not null,
	birth_year date null,
    nationality char(255)
    
);

create table books(
	book_id int primary key auto_increment,
	book_name char(255) not null,
    category char(255) not null,
    author_id int,
    price decimal(18,2) not null default '0' check(price >= 0),
    publish_year int not null,
    constraint fk_authors
    foreign key (author_id)
    references authors(author_id)
    
    
);
create table customers(
	customer_id int primary key auto_increment,
	full_name_customer char(255) not null,
	email char(255) not null unique,
    phone char(10) not null unique,
	registration_date DATE DEFAULT (CURRENT_DATE)
    
    
);
insert into authors
values
(null,'Nguyen Van Truong','2000-12-01','VN'),
(null,'Nguyen Van Be','1995-01-01','VN'),
(null,'Nguyen Van Teo','2005-06-11','VN');


insert into books
values
(null,'Chi Pheo','Van hoc',(SELECT author_id FROM authors WHERE full_name_author = 'Nguyen Van Truong'),200000,1999),
(null,'Sinh ton giua xa hoi','Ky nang',(select author_id from authors where full_name_author = 'Nguyen Van Be'),30000,2025),
(null,'Con duong chan ly','Trinh tham',(select author_id from authors where full_name_author = 'Nguyen Van Teo'),500000,2007);

insert into customers
values
(null,'Nguyen Van A','nguyena@gmail.com','0902030405','2026-4-26'),
(null,'Nguyen Van B','nguyenb@gmail.com','0902030406','2025-12-26'),
(null,'Nguyen Van C','nguyenc@gmail.com','0702030406','2000-1-26'),
(null,'Nguyen Van D','nguyend@gmail.com','0702030006','2001-1-1'),
(null,'Nguyen Van E','nguyenE@gmail.com','0709030406','2007-9-2');

insert into customers
values
(null,'Nguyen Van F','nguyena@gmail.com','0902030905','2026-4-26');

-- vì chúng ta đặt email là unique nên chúng ta không được thêm email và trùng vì bây giờ nó là duy nhất 