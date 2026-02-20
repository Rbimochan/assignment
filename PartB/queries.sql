-- Part B: Task 3 - SQL Queries

-- a) Display the bookId, title, and genreCode of all books in the database, ordered by title alphabetically.
select bookid,
       title,
       genrecode
  from book
 order by title asc;

-- b) Count the number of distinct customers who purchased books from the 'Science Fiction' or 'Science' genres.
select count(distinct p.customerid) as customercount
  from purchase p
  join book b
on p.bookid = b.bookid
  join genre g
on b.genrecode = g.genrecode
 where g.title in ( 'Science Fiction',
                    'Science' );

-- c) Show the number of purchases per genre. Output should include the genre title and the total number of purchases.
select g.title as genretitle,
       count(p.bookid) as totalpurchases
  from genre g
  join book b
on g.genrecode = b.genrecode
  join purchase p
on b.bookid = p.bookid
 group by g.title;

-- d) List the titles of genres where the number of purchases is more than one.
select g.title
  from genre g
  join book b
on g.genrecode = b.genrecode
  join purchase p
on b.bookid = p.bookid
 group by g.title
having count(p.bookid) > 1;