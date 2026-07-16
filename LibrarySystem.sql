-- Creating a library system 

create database LibrarySystem;
use LibrarySystem;

-- Creating tables with at least three data types

create table Authors(
author_id INT primary key,
author_name VARCHAR(255),
birth_date DATE,
death_date DATE null
);

create table Genres(
genre_id INT primary key,
genre_name VARCHAR(255)
);

create table Books(
book_id INT primary key,
book_name VARCHAR(255),
author_id INT,
genre_id INT,
year_published INT,
foreign key (author_id) references Authors(author_id),
foreign key (genre_id) references Genres(genre_id)
);

create table LibraryMembers(
member_id INT primary key,
first_name VARCHAR(255),
last_name VARCHAR(255),
join_date DATE
);

create table Loans(
loan_id INT primary key,
member_id INT,
book_id INT,
loan_date DATE,
due_date DATE,
date_returned DATE,
returned BOOLEAN,
foreign key (member_id) references LibraryMembers(member_id),
foreign key (book_id) references Books(book_id)
);

-- at least 3 queries to insert data 

insert into Authors (author_id, author_name, birth_date, death_date)
values
(1, 'Charles Dickens', '1812-02-07', '1870-06-09'),
(2, 'Freida McFadden', '1980-05-01', NULL),
(3, 'Amelia Gentleman', '1964-07-15', NULL),
(4, 'Roald Dahl', '1916-09-13', '1990-11-23'),
(5, 'Chimamanda Ngozi Adichie', '1977-09-15', NULL),
(6, 'Sally Rooney', '1991-02-20', NULL),
(7, 'Talia Hibbert', '1996-01-19', NULL),
(8, 'Bernadine Evaristo', '1959-05-28', NULL);

alter table Books
add replacement_cost DECIMAL(5,2);

insert into Books (book_id, book_name, author_id, genre_id, year_published, replacement_cost)
values
(101, 'Oliver Twist', 1, 001, 1838, 4.50),
(102, 'The Housemaid', 2, 002, 2022, 3.00),
(103, 'The Windrush Betrayal', 3, 003, 2019, 2.50),
(104, 'James and the Giant Peach', 4, 004, 1961, 1.75),
(105, 'Half of a Yellow', 5, 005, 2006, 3.50),
(106, 'Normal People', 6, 006, 2018, 4.00),
(107, 'Get a Life Chloe Brown', 7, 007, 2021, 2.00),
(108, 'Mr Loverman', 8, 008, 2013, 5.50);

insert into Genres (genre_id, genre_name)
values
(001, 'Classics'),
(002, 'Thriller'),
(003, 'Non-fiction'),
(004, 'Childrens'),
(005, 'Literary fiction'),
(006, 'Contemporary'),
(007, 'RomCom'),
(008, 'Cultural fiction');

insert into LibraryMembers (member_id, first_name, last_name, join_date)
values
(201, 'Sarah', 'Jones', '2023-09-23'),
(202, 'Paul', 'Simons', '2016-10-01'),
(203, 'Peter', 'Griffin', '2008-09-01'),
(204, 'Hayley', 'Smith', '2025-08-06'),
(205, 'Karen', 'Roberts', '2021-06-18'),
(206, 'Hazel', 'Marie', '2017-09-21'),
(207, 'Reece', 'Brown', '2026-08-07'),
(208, 'Evelyn', 'David', '2005-03-04');

select * 
from LibraryMembers;

insert into Loans (loan_id, member_id, book_id, loan_date, due_date, date_returned, returned)
values
(301, 201, 101, '2026-09-01', '2026-10-01', '2026-09-15', TRUE),
(302, 202, 102, '2026-04-12', '2026-05-12', null, FALSE),
(303, 203, 103, '2026-02-03', '2026-03-03', '2026-03-01', true),
(304, 204, 104, '2025-11-01', '2025-12-01', '2025-11-30', true),
(305, 205, 105, '2024-06-14', '2024-07-14', null, FALSE),
(306, 206, 106, '2024-02-19', '2024-03-19', '2024-03-15', true),
(307, 207, 107, '2023-10-17', '2023-11-17', null, FALSE),
(308, 208, 108, '2023-08-16', '2023-09-16', '2023-09-01', true);

select * 
from Loans;

alter table LibraryMembers
add email VARCHAR(255) unique;

update LibraryMembers set email = 'sarahjones@example.com' where member_id = 201;
update LibraryMembers set email = 'pauls@example.com' where member_id = 202;
update LibraryMembers set email = 'petergrif@example.com' where member_id = 203;
update LibraryMembers set email = 'hsmith@example.com' where member_id = 204;
update LibraryMembers set email = 'karenroberts@example.com' where member_id = 205;
update LibraryMembers set email = 'hazelm@example.net' where member_id = 206;
update LibraryMembers set email = 'reeceb@example.co.uk' where member_id = 207;
update LibraryMembers set email = 'evedavid@example.org' where member_id = 208;

select *
from LibraryMembers;

alter table Authors
modify author_name VARCHAR(255) not null;


-- 5 queries to retrieve data 
-- Shows the name of the book and when it was published
select book_name, year_published
from Books;

-- Shows all authors from our library who are still alive, ordering in alphabetical order
select * 
from Authors
where death_date is null
order by author_name ASC;

-- Finding any books that being with T or were published in or after 1837
select *
from Books
where book_name like 'T%' or year_published >= 1837;

-- Shows all library members who joined between 1 Jan 2008 and 23 Sept 2023. Ordering from oldest to newest joiner
select * 
from LibraryMembers
where join_date between '2008-09-01' and '2023-09-23'
order by join_date asc;

-- Shows all books where their replacement cost is equal to or less that £3. orders it by cheapest to most expensive
select *
from Books
where replacement_cost <=3.00
order by replacement_cost asc;

-- deleted the loan id 304
delete from Loans
where loan_id = 304;

select *
from loans;

-- Aggregate functions

-- found the total replacement cost of all books combined and then found the average cost of replacing a book
select 
sum(replacement_cost) as total_cost,
avg(replacement_cost) as average_cost
from books;

-- showed how many library members joined in 2025
select count(*) as members_joined
from LibraryMembers
where Year(join_date) = 2025;

insert into Books (book_id, book_name, author_id, genre_id, year_published, replacement_cost)
values
(109, 'Americanah', 5, 008, 2013, 6.00),
(110, 'The Inmate', 2, 002, 2018, 2.50),
(111, 'Matilda', 4, 004, 1988, 7.50);

select *
from Books;

use LibrarySystem;

insert into Loans (loan_id, member_id, book_id, loan_date, due_date, date_returned, returned)
values
(309, 202, 110, '2026-01-04', '2026-02-04', null, FALSE),
(310, 202, 111, '2025-12-03', '2025-11-03', null, FALSE);

select * from
Loans;

-- Shows all authors and the books they have written, in alphabetical order for the book name
select * 
from Authors left join Books
on Authors.author_id = Books.author_id
order by book_name asc;

-- Shows all the members who have library books loaned out, ordered by newest to oldest loan date
select *
from LibraryMembers inner join Loans
on LibraryMembers.member_id = Loans.member_id
order by loan_date desc;

-- Shows all library members who have not returned their books ordered by oldest to newest due date
select *
from LibraryMembers inner join Loans
on LibraryMembers.member_id = Loans.member_id
where Loans.returned = false
order by due_date asc;

-- Shows all books and their genres where the book was published in or after 2013
select b.book_name, g.genre_name,
from Books b
right join Genres g on b.genre_id = g.genre_id
where b.year_published >= 2013;

-- Select all childrens books and put them in alphabetical order
select b.book_name, g.genre_name
from Books b
inner join Genres g on b.genre_id = g.genre_id
where g.genre_name = 'Childrens'
order by book_name;

use LibrarySystem;

-- using built in functions

-- Puts members first and last names together in alphabetical order
select CONCAT(first_name,' ',last_name) as full_name
from LibraryMembers
order by first_name asc;

-- Ranks books from newest to oldest
select book_name,
RANK() over (order by year_published DESC) as book_age
from Books;

-- Reformatted the dates for authors' birth and death dates
select 
birth_date, 
death_date,
DATE_FORMAT (birth_date, 'dd-MM-yyyy') as format_birth_date,
DATE_FORMAT (death_date, 'dd-MM-yyyy') as format_death_date
from Authors;

-- Create a function
-- Tried to use Delimiter/begin and end but it wouldn't work

create function Calculate_Days_Overdue (due DATE)
returns INT
deterministic 
return DATEDIFF(CURDATE(), due);

-- Test 
select Calculate_Days_Overdue('2024-04-01');

select 
member_id,
Calculate_Days_Overdue(due_date) as overdue_by
from Loans;

use librarysystem;

-- Create procedure to charge replacement cost for overdue book 
DELIMITER //

create procedure ChargeReplacementCost(in p_loan_id INT)
begin
	select b.replacement_cost
	from Loans l
	join Books b on l.book_id = b.book_id
	where l.loan_id = p_loan_id;
end //

DELIMITER ;

call ChargeReplacementCost(307);

use LibrarySystem;

drop procedure if exists ChargeReplacementCost;


-- Had to create the procedure again as DBeaver would not accept delimiters, please see attempt above
-- Create procedure to charge replacement cost for overdue book
create procedure ChargeReplacementCost(in p_loan_id INT)
begin
	select b.replacement_cost
	from Loans l
	join Books b on l.book_id = b.book_id
	where l.loan_id = p_loan_id;
end;

call ChargeReplacementCost(307);