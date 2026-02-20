-- Part B: Task 2 - Table Creation

-- 1. Create Genre Table
create table genre (
   genrecode varchar(10) primary key,
   title     varchar(100) not null
);

-- 2. Create Customer Table
create table customer (
   customerid   int primary key,
   name         varchar(100) not null,
   emailaddress varchar(150) unique not null
);

-- 3. Create Book Table
create table book (
   bookid    varchar(10) primary key,
   title     varchar(200) not null,
   genrecode varchar(10),
   price     decimal(10,2) not null,
   foreign key ( genrecode )
      references genre ( genrecode )
);

-- 4. Create Purchase Table
create table purchase (
   customerid   int,
   bookid       varchar(10),
   purchasedate date not null,
   primary key ( customerid,
                 bookid,
                 purchasedate ),
   foreign key ( customerid )
      references customer ( customerid ),
   foreign key ( bookid )
      references book ( bookid )
);

-- Insert Sample Data for Testing (Based on Assignment Data)
-- Genres
insert into genre (
   genrecode,
   title
) values ( 'G01',
           'Romance' ),( 'G02',
                         'Science Fiction' ),( 'G03',
                                               'Science' );

-- Customers
insert into customer (
   customerid,
   name,
   emailaddress
) values ( 101,
           'John Doe',
           'john.doe@gmail.com' ),( 203,
                                    'Amy Smith',
                                    'amy_smith@yahoo.com' ),( 313,
                                                              'Rob Banks',
                                                              'rob313@hotmail.com' ),( 019,
                                                                                       'Nina Patel',
                                                                                       'nina019@live.com' ),( 777,
                                                                                                              'Chris Fox',
                                                                                                              'chris777@outlook.com'
                                                                                                              ),( 009,
                                                                                                                                     'Emma Stone'
                                                                                                                                     ,
                                                                                                                                     'emma009@rediffmail.com'
                                                                                                                                     )
                                                                                                                                     ;

-- Books
insert into book (
   bookid,
   title,
   genrecode,
   price
) values ( 'B001',
           'The Time Machine',
           'G02',
           4.99 ),( 'B002',
                    'Pride and Prejudice',
                    'G01',
                    5.99 ),( 'B003',
                             'The Selfish Gene',
                             'G03',
                             6.49 ),( 'B004',
                                      'Dune',
                                      'G02',
                                      7.99 ),( 'B005',
                                               'A Brief History of Time',
                                               'G03',
                                               8.50 ),( 'B007',
                                                        'The Great Gatsby',
                                                        'G01',
                                                        5.49 );

-- Purchases
insert into purchase (
   customerid,
   bookid,
   purchasedate
) values ( 101,
           'B002',
           '2022-01-07' ),( 203,
                            'B001',
                            '2022-08-15' ),( 313,
                                             'B003',
                                             '2022-09-03' ),( 019,
                                                              'B005',
                                                              '2022-09-05' ),( 777,
                                                                               'B004',
                                                                               '2022-10-10' ),( 101,
                                                                                                'B001',
                                                                                                '2022-10-12' ),( 009,
                                                                                                                 'B007',
                                                                                                                 '2022-11-01'
                                                                                                                 );