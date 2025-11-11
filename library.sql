create table book (bookid int,bookname varchar(20),author varchar(20),price int,publisher varchar(20));

insert into book values(1,'c','Balu',100,'BPB');
insert into book values(2,'c++','Gowri',200,'MCGRAW');
insert into book values(3,'java','Mano',300,'BPB');
insert into book values(4,'perl','james',400,'BPB');
insert into book values(5,'Ruby','Antony',500,'MCGRAW');

/*display all records*/
select*from book;

/*number of books in library*/
select count(bookid)from book;

/*only bookname*/
select bookname from book;

/*display author name of c++*/
select author from book where  bookname='c++'; 

/*book name where price b/w 200 to 400*/
select bookname from book where price between 200 and 400;

/*bookname above 200*/
select bookname from book where  price>200;


/*bookname written by antony*/
select bookname from book where author = 'antony';

/*highest price*/
select bookname from book where price = ( select max(price) from book);


/*number of books by each publisher*/

select count(publisher) from book group by publisher;

/*average price of book published by mcgraw*/

select avg(price) from book where publisher in (select publisher from book where publisher ='MCGRAW');

/* frist two rows*/
select *from book limit 2;

/*last two rows*/
select*from book order by bookid  desc limit 2;
/*lowest price*/
select bookname from book where price = ( select min(price) from book);
