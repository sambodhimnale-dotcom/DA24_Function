create table Train(
Sr_no int primary key,
Station_code varchar,
Train_number int,
Destination varchar,
Ticket_type varchar,
Passenger int,
Fare int,
Time_of_day varchar
);

select * from Train;

insert into Train (Sr_no, Station_code, Train_number, Destination, Ticket_type, Passenger, Fare, Time_of_day)
values (1,'MUM',1201,'DELHI','Express',1,1500,'Morning'),
(2,'DEL',3055,'KOLKATA','Local',2,350,'Afternoon'),
(3,'BLR',7890,'CHENNAI','Sleeper',4,2200,'Night'),
(4,'HYD',4511,'MUMBAI','Express',0,1850,'Morning'),
(5,'KOL',6003,'PUNE','',3,480,'Afternoon'),
(6,'PUN',2110,'DELHI','Sleeper',1,1650,'Night'),
(7,'MUM',1201,'AHMEDABAD','Express',2,900,'Morning'),
(8,'DEL',3055,'JAIPUR','Local',1,210,'Afternoon'),
(9,'BLR',7890,'KOCHI','',5,1950,'Night'),
(10,'HYD',4511,'MUMBAI','Express',0,3700,'Morning');

select * from train;

---Example1 code for ticket type

create or replace  function code(ticket_type varchar)
returns int as $$
declare c_code int;
begin
		if ticket_type = 'Express' then c_code := 101;
		elseif ticket_type = 'Sleeper' then c_code := 102;
		elseif ticket_type = 'Local' then c_code := 105;
		else c_code := 0;
		end if;
		return c_code;
end;
$$ language plpgsql;

select code('Express'); --101

select code('Sleeper'); --102

select code('Local'); --105

select sr_no,station_code,Train_number,Ticket_type,code(ticket_type) from train;

alter table train add column code int;

select * from train;

update train set code = code(ticket_type);

---Example2 Seat_coach as Passenger

select * from Train;

create or replace  function Seat_coach(passenger int)
returns varchar as $$
declare seats text;
begin
		if passenger = 0 then seats := 'Vacant';
		elseif passenger <= 3 then seats := 'Reserve';
		else seats := 'Full' ;
		end if;
		return seats;
end;
$$ language plpgsql;

select Seat_coach(1); --Reserve

select Seat_coach(4); --Full

select Seat_coach(0); --vacant

select sr_no,station_code,Train_number,passenger,seat_coach(passenger) from train;

alter table train add column Seat_coach varchar;

select * from train;

update train set seat_coach = Seat_coach(passenger);


