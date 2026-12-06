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
                     city_id int primary key auto_increment,
                     country_id int, -- Lägger till country_id till city för att kunna koppla ihop med country.
                     constraint fk_country -- Skapar en begränsning med namnet fk_country.
                       foreign key (country_id)-- Anger vilken kolumn som ska kontrolleras mot den andra tabellens
                           -- Primary Key.
                        references country(country_id) -- Anger tabellen och kolumnen som Foreign Key ska hänvisa till.
);
-- 3.
 insert into city (city_name, inhabitants, country_id)
 values  ('Oujda',506224   , 54);

 -- 4.

select * -- Välj alla kolumner.
from country -- Från tabell country.
join city on country.country_id = city.country_id; -- Sätt ihop country med city, använd country_id för att få
-- rätt värde på rätt rad.

 create view sumCity as -- Skapar vyn sumCity.
     select country,  -- Visar länderna som finns i tabellen country tack vare att den tabellen väljs med commandot
                      -- from nedan.
            count( city_name), -- Räknar antalet städer för varje land.
            sum(inhabitants) -- Summerar antalet invånare för alla städerna i respektive land.
 from country -- Anger vilken tabell som datan ska komma ifrån.
join city on country.country_id = city.country_id -- Kombinerar ihop city med country i frågan till databasen.
 group by country; -- Grupperar raderna efter land, så att count och sum beräknas för varje enskilt land.


update country
set langugade_code = 'se',
    currency_code = 'SEK',
    national_day = '6 juni'
    where country = 'Sweden';

insert into city (city_name, inhabitants, country_id)
values ('Stockholm', 2000000, '103' );

-- 5.

create table  restaurant(

                            restaurant_id int primary key auto_increment,
                            name varchar(255),
                            employe_count int,
                            rating int check (rating<6),
                            city_id int,
                            constraint fk_city_id
                            foreign key (city_id)
                            references city (city_id)


);


-- 6.
 insert into restaurant(name, employe_count, rating, city_id)
 values ('By George restaurant and bar', 16, 4.8,14)

 -- 7.



