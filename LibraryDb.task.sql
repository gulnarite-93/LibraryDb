

Use LibraryDb


Create Table Books(
Id int primary key identity,
Title varchar(200) not null,
Author varchar(100) not null,
ISBN varchar (20) not null unique,
Genre varchar (50) not null,
PublishedYear int not null
);


Create Table Members(
Id int primary key identity,
FirstName varchar (50) not null,
LastName varchar (50) not null,
Email varchar (100) not null unique,
MembershipDate date not null,
PhoneNumber varchar (20) not null unique
);


Alter Table Books Add PageCount int;

Alter Table Books Alter Column Genre varchar (70);

Alter Table Books Alter Column Genre varchar(70) not null;





Insert Into Books (title,author,isbn,genre,publishedyear) 
Values
('Gecəyarı kitabxanası','Matt Haig','9780525559474','fantastika',2020),
('Harry Potter və fəlsəfə daşı','J.K.Rowling', '9780747532699','fantastika',1997),
('Mavi qatarın sirri', 'Agatha Christie', '9780007120697', 'dedektiv', 1928),
('Fobiya', 'Wulf Dorn', '9786050923056', 'psixoloji triller', 2013),
('Kerri bacı', 'Theodore Dreiser', '9780140435153', 'klassika', 1900);


Select * From Books;




Insert Into Members (FirstName,LastName,Email,MembershipDate,PhoneNumber)
Values
('Aysel', 'Ismayilova', '123@gmail.com', '2022-01-15','0501111111'),
('Leyla', 'Memmedova', '234@gmail.com', '2023-05-10', '0502222222'),
('Gunay', 'Eliyeva', '345@gmail.com', '2024-03-20', '0503333333'),
('Aydin', 'Aslanov', '456@gmail.com', '2025-06-12', '0514444444'),
('Elcan', 'Veliyev', '567@gmail.com', '2026-02-14', '0515555555');


Select * From Members;




Select * From Books Where PublishedYear>2000;

Select Concat(FirstName, ' ' , LastName)
As FullName From members;

Select * From Books Where PublishedYear Between 1990 and 2010;

Select * From Books Where Title Like '%Harry%';

Select Genre, Count(*) As BookCount From Books Group By Genre;

Select * From Members Where MembershipDate>= DateAdd(year,-5,GetDate());