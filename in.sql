 drop database if exists solicode_blog;
 create database solicode_blog;
 use solicode_blog;

create table users(
    id_user int primary key auto_increment,
    first_name varchar(20) not null,
    last_name varchar(25) not null,
    email varchar(100) unique,
    your_password varchar(20) not null
) comment "create table user";

create table category(
   id_category int primary key auto_increment,
    T_name varchar(30)
) comment "create table category";

create table article(
    id_article int primary key auto_increment,
    title varchar(30) not null ,
    content text not null,
    date_pub date,
    T_statsu enum("published","draft") default "draft",
    id_user int,
    id_category int,
    foreign key (id_category) references category(id_category),
    foreign key (id_user) references users(id_user)
);

create table comments(
   id_comments int primary key  auto_increment,
   content text not null,
   date_pub date,
   id_user int,
   id_article int,
   foreign key (id_user) references users(id_user),
   foreign key (id_article) references article(id_user)

) comment "create table comments";

insert  into category(T_name)
values  ("CSS"),
         ("js"),
         ("html");
         
insert into users ( first_name, last_name, email,  your_password)
values ("Hassan","Ben","Hav@gmail.com","2341"),
	   ("Salah","mo","texts@gmail.com","41"),
       ("mohammed","kiu","lki@gmail.com","9041");
       
insert into article (  title,  content , date_pub ,  T_statsu ,   id_user,id_category)
values ("the css","Lorem ipsum dolor sit amet consectetur adipisicing elit. Quas, voluptatem!","2026-12-7","published",1,1),
	    ("the Js","Lorem ipsum dolor sit amet consectetur adipisicing elit. Quas, voluptatem!","2022-8-7","published",2,2),
        ("the Html","Lorem ipsum dolor sit amet consectetur adipisicing elit. Quas, voluptatem!","2026-5-7","draft",3,3);


