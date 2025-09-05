CREATE DATABASE aggregates;
CREATE TABLE aggregates.batman(
  id INTEGER PRIMARY KEY,
  first_name TEXT,
  last_name TEXT,
  sex CHAR(1),
  age INTEGER,
  price DOUBLE,
  start_date DATE,
  gift TEXT
);
INSERT INTO aggregates.batman VALUES (1, 'Alicja', 'Rogal', 'F', 16, 100.25,'2020-01-02', 'rower' );
INSERT INTO aggregates.batman VALUES (2, 'Iwona', 'Kowalska', 'F', 33, 56.58, '2020-01-03', 'komputer');
INSERT INTO aggregates.batman VALUES (3, 'Igor', 'Kowalski', 'M', 50, 68.00, '2020-01-04', 'karty');
INSERT INTO aggregates.batman VALUES (4, 'Kamil', 'Juszczak', 'M', 50, 40.87, '2020-01-05', 'piłka'); 
INSERT INTO aggregates.batman VALUES (5, 'Konrad', 'Kowal', 'M', 18, 32.63, '2020-01-06', 'herbata' );
INSERT INTO aggregates.batman VALUES (6, 'Iwona', 'Feniks', 'F', 35, 78.98, '2020-01-07', 'okno' );
INSERT INTO aggregates.batman VALUES (7, 'Robert', 'Lew', 'M', 40, 120.32, '2020-01-08', 'drzwi');
INSERT INTO aggregates.batman VALUES (8, 'Tomasz', 'Nowak', 'M', 60, 150.00, '2020-01-09', 'korona');
INSERT INTO aggregates.batman VALUES (9, 'Aldona', 'Buk', NULL, NULL, 121.25, '2020-01-10', 'wycieczka');

#a. Policz, ile jest rekordów w tabeli (po id).
select count(ID)
from aggregates.batman;
#b. Policz, ile jest rekordów z wiekiem.
select count(*)
From aggregates.batman
Where age is not null;
#c. Ilu mężczyzn ma więcej niż 40 lat?
select count(*)
from aggregates.batman
where age>40 and sex='M';
#d. Oblicz sumę wszystkich cen.
select sum(price)
from aggregates.batman;
#e. Oblicz łączny wiek kobiet.
select sum(age)
from aggregates.batman
where sex='F';
#f. Podaj łączną wartość komputera i okna.
select sum(price)
from aggregates.batman
where gift='komputer' or gift='okno';
#g. Podaj maksymalną cenę.
select max(price)
from aggregates.batman;
#h. Podaj najpóźniejszą datę
select max(start_date)
from aggregates.batman;
#i. Podaj nazwisko rozpoczynające się literą, która jest najbliżej końca alfabetu
select last_name
from aggregates.batman
order by last_name desc
limit 1;
#j. Podaj minimalną cenę.
select min(price)
from aggregates.batman
where price is not null;
#k. Podaj najwcześniejszą datę
select min(start_date)
from aggregates.batman;
#l. Podaj nazwisko rozpoczynające się literą, która jest najbliżej początku alfabetu
select last_name
from aggregates.batman
order by last_name asc
limit 1;
#m. Jednocześnie podaj cenę minimalną oraz maksymalną. Nadaj odpowiednie aliasy.
select max(price) as 'Maksymalna', min(price) as 'Minimalna'
from aggregates.batman;
#n. Oblicz różnicę pomiędzy ceną maksymalną, a minimalną.
select max(price)-min(price)
from aggregates.batman;
#o. Oblicz średnią wieku.
select avg(age)
from aggregates.batman
where age is not null;
#p. Oblicz średnią wieku za pomocą COUNT oraz SUM.
select sum(age)/count(age)
from aggregates.batman
where age is not null;
#q. Oblicz średni wiek dla kobiet oraz średni wiek dla mężczyzn.
select avg(case when sex='f' then age end) as 'Średni wiek kobiet', avg(case when sex='M' then age end) as 'Średni wiek mężczyzn'
from aggregates.batman
where age is not null;