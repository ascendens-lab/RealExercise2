-- 1.
create table country (
                         country_id int primary key auto_increment,
                         country varchar(255) ,
                         continent varchar(255),
                         langugade_code varchar(2),
                         currency_code varchar(3),
                         national_day varchar(255)
                     );

create table city(
                     city_name varchar(255),
                     inhabitants int,
                     city_id int primary key key auto_increment,
                     country_id int,
                     constraint fk_country
                       foreign key (country_id)
                          references country(country_id)
);
-- 3.
 insert into city (city_name, inhabitants, country_id)
 values  ('Oslo',1100000, 1)

