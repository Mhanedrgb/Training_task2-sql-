create database movie
use movie

create table actor(
act_id int primary key identity(1,1),
act_fname varchar(20), 
act_lname varchar(20),
act_gender varchar(1)
)

create table director(
dir_id int primary key identity(1,1),
dir_fname varchar(20),
dir_lname varchar(20)
)

create table movie(
mov_id int primary key identity(1,1),
mov_title varchar(50),
mov_year int,
mov_time int,
mov_lang varchar(50),
mov_dt_rel date,
mov_rel_country varchar(5)
)

create table movie_direction(
dir_id int references director(dir_id),
mov_id int references movie(mov_id),
primary key(dir_id, mov_id)
)

create table movie_cast(
act_id int references actor(act_id),
mov_id int references movie(mov_id),
role varchar(30),
primary key(act_id, mov_id)
)

create table genres(
gen_id int primary key identity(1,1),
gen_title varchar(20)
)

create table movie_genres(
mov_id int references movie(mov_id),
gen_id int references genres(gen_id),
primary key(gen_id, mov_id)
)

create table reviewer(
rev_id int primary key identity(1,1),
rev_name varchar(30)
)

create table rating(
mov_id int references movie(mov_id),
rev_id int references reviewer(rev_id),
primary key(rev_id, mov_id),
rev_stars int,
num_o_ratings int
)
