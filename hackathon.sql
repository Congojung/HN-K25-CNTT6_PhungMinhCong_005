create database hackathon3;
use hackathon3;

-- 1

create table Teams (
    team_id varchar(5) primary key,
    team_name varchar(100) unique not null,
    stadium varchar(100) unique not null,
    coach varchar(100) not null,
    market_value decimal(15,2) not null,
    status varchar(20) default 'Active',
    constraint chk_market_value check (market_value > 0)
);

create table Players(
    player_id varchar(5) primary key,
    full_name varchar(100) not null,
    position varchar(50) not null,
    nationality varchar(50),
    team_id varchar(5),
    salary decimal(15,2) not null,
    birth_year int,
    foreign key (team_id) references Teams(team_id)
);

create table Matches(
    match_id int auto_increment primary key,
    team_id varchar(5),
    opponent_name varchar(100),
    match_date datetime,
    ticket_sold int,
    foreign key (team_id) references Teams(team_id)
);

create table Statistics(
    stat_id int auto_increment primary key,
    match_id int,
    player_id varchar(5),
    goals int,
    assists int,
    foreign key (match_id) references Matches(match_id),
    foreign key (player_id) references Players(player_id)
);

-- 2. Insert dữ liệu

-- Teams
insert into Teams(team_id, team_name, stadium, coach, market_value, status)
values
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'),
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'),
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'),
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'),
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');

-- Players
insert into Players(player_id, full_name, position, nationality, team_id, salary, birth_year)
values
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000),
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001),
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992),
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994),
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);

insert into Matches(team_id, opponent_name, match_date, ticket_sold)
values
('T01', 'Arsenal', '2025-11-10 20:00:00', 55000),
('T03', 'Manchester United', '2025-11-12 18:30:00', 60000),
('T05', 'Manchester City', '2025-11-15 22:00:00', 40000),
('T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

-- Statistics
insert into Statistics(match_id, player_id, goals, assists)
values
(1, 'P01', 2, 0),
(1, 'P02', 1, 1),
(2, 'P03', 1, 0),
(3, 'P01', 1, 0),
(3, 'P05', 0, 1);
-- 1
update Teams
set coach = 'Ruud van Nistelrooy'
where team_id = 'T04';

-- 2
update Players
set salary = salary * 1.10
where nationality = 'Anh';

-- 3
delete from Statistics
where goals = 0 and assists = 0;

-- 4
update Teams
set status = 'Relegated'
where market_value < 900000000;

-- 5
update Matches
set ticket_sold = 0
where ticket_sold is null
  and month(match_date) = 11
  and year(match_date) = 2025;
  
-- Phan 3
-- co ban 

-- 1
select full_name
from Players
where salary between 200000 and 400000;

-- 2
select full_name, position
from Players
where full_name like 'B%';

-- 3
select team_name, stadium, market_value
from Teams
order by market_value desc;

-- 4
select full_name
from Players
order by birth_year desc
limit 3;

-- 5
select match_id, team_id, opponent_name, match_date, ticket_sold
from Matches
where month(match_date) = 11
  and year(match_date) = 2025;

-- 6
select team_id, team_name, stadium, coach, market_value, status
from Teams
where team_name like 'Man%'
   or team_name like '%City';

-- 7
select distinct p.player_id, p.full_name, p.position, p.nationality, p.team_id, p.salary, p.birth_year
from Players p
join Statistics s on p.player_id = s.player_id
where s.goals between 1 and 3;

-- 8
select team_id, team_name, stadium, coach, market_value, status
from Teams
order by stadium asc;
-- nang cao
-- 1
select m.match_id, p.full_name, s.goals, m.match_date
from Players p
join Statistics s on p.player_id = s.player_id
join Matches m on s.match_id = m.match_id
where p.nationality = 'Na Uy';
