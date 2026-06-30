
use realestates;

insert into property values
('P031', 1, 1, 'Apartment', 2021, 1000, 'East', 2, 'Rent', 'Available', NULL, 12000, '2026-04-01'),
('P032', 2, 1, 'House', 2022, 1400, 'West', 3, 'Rent', 'Available', NULL, 14000, '2026-04-02'),
('P033', 3, 1, 'Apartment', 2023, 1100, 'North', 2, 'Rent', 'Available', NULL, 13000, '2026-04-03'),
('P034', 4, 1, 'House', 2021, 1500, 'South', 3, 'Rent', 'Available', NULL, 14500, '2026-04-04'),
('P035', 5, 1, 'Apartment', 2022, 1200, 'East', 2, 'Rent', 'Available', NULL, 12500, '2026-04-05');

insert into property values
('P036', 6, 2, 'House', 2019, 1500, 'East', 3, 'Sale', 'Available', 3000000, NULL, '2026-04-06'),
('P037', 7, 3, 'Apartment', 2018, 1200, 'West', 2, 'Sale', 'Available', 4500000, NULL, '2026-04-07'),
('P038', 8, 4, 'House', 2017, 1700, 'North', 3, 'Sale', 'Available', 5500000, NULL, '2026-04-08'),
('P039', 9, 5, 'Apartment', 2016, 1000, 'South', 2, 'Sale', 'Available', 2500000, NULL, '2026-04-09'),
('P040', 10, 6, 'House', 2018, 1600, 'East', 3, 'Sale', 'Available', 4000000, NULL, '2026-04-10');

insert into deals(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate) values
('P036', 11, 6, 1, 3000000, '2023-01-10', 2.5),
('P037', 12, 7, 1, 4500000, '2023-02-10', 2.5),
('P038', 13, 8, 1, 5500000, '2023-03-10', 2.5),
('P039', 14, 9, 1, 2500000, '2023-04-10', 2.5),
('P040', 15, 10, 1, 4000000, '2023-05-10', 2.5);

insert into deals(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate) values
('P011', 16, 46, 2, 5600000, '2018-02-10', 2.0),
('P012', 17, 47, 3, 17000, '2018-03-10', 2.0),
('P013', 18, 48, 4, 6100000, '2018-04-10', 2.0),
('P014', 19, 49, 5, 16000, '2018-05-10', 2.0),
('P015', 20, 50, 6, 7200000, '2018-06-10', 2.0);

insert into property values
('P041', 1, 7, 'House', 2022, 2500, 'North', 5, 'Sale', 'Available', 15000000, NULL, '2026-04-11'),
('P042', 2, 8, 'Apartment', 2023, 1300, 'East', 3, 'Rent', 'Available', NULL, 50000, '2026-04-12'),
('P043', 3, 9, 'House', 2021, 2400, 'West', 4, 'Sale', 'Available', 14000000, NULL, '2026-04-13'),
('P044', 4, 10, 'Apartment', 2022, 1200, 'South', 3, 'Rent', 'Available', NULL, 45000, '2026-04-14'),
('P045', 5, 11, 'House', 2023, 2600, 'East', 5, 'Sale', 'Available', 16000000, NULL, '2026-04-15');


SELECT p.propid, a.houseno, a.streetname, a.city, p.rent_price
FROM property p
JOIN address a ON p.addressid = a.addressid
WHERE a.city = 'Guwahati'
AND p.construction_year > 2023
AND LOWER(p.purpose) = 'rent'
AND LOWER(p.propstatus) = 'available';

SELECT a.houseno, a.streetname, a.city, a.state, a.pincode
FROM property p
JOIN address a ON p.addressid = a.addressid
WHERE p.sale_price BETWEEN 2000000 AND 6000000;

SELECT a.houseno, a.streetname, a.city, p.num_bedrooms, p.rent_price
FROM property p
JOIN address a ON p.addressid = a.addressid
WHERE LOWER(p.purpose) = 'rent'
AND LOWER(a.streetname) LIKE '%gs road%'
AND p.num_bedrooms >= 2
AND p.rent_price < 15000;

SELECT u.firstname, u.lastname, SUM(d.deal_price) AS total_sales
FROM deals d
JOIN agent ag ON d.agentid = ag.agentid
JOIN users u ON ag.agentid = u.userid
WHERE YEAR(d.deal_date) = 2023
GROUP BY u.userid, u.firstname, u.lastname
ORDER BY total_sales DESC
LIMIT 1;

SELECT *
FROM property
WHERE sale_price = (
    SELECT MAX(sale_price)
    FROM property
);

SELECT *
FROM property
WHERE rent_price = (
    SELECT MAX(rent_price)
    FROM property
);

select * from property where lower(purpose) = 'sale' and lower(propstatus) ='available' and sale_price between 2000000 and 6000000;

DELETE FROM deals 
WHERE propid IN (
'P036','P037','P038','P039','P040',
'P011','P012','P013','P014','P015'
);

DELETE FROM property 
WHERE propid IN (
'P031','P032','P033','P034','P035',
'P036','P037','P038','P039','P040',
'P041','P042','P043','P044','P045'
);

insert into address
(addressid, houseno, streetname, street_number, city, state, pincode)
values
(31, '200A', 'GS Road', 31, 'Guwahati', 'Assam', '781005'),
(32, '300B', 'Zoo Road', 32, 'Guwahati', 'Assam', '781024');

insert into property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
values

('P031', 36, 31, 'Apartment', 2024, 1100, 'East', 2, 'Rent', 'Available',
 NULL, 14000, '2026-04-01'),

('P032', 37, 32, 'House', 2023, 1800, 'West', 3, 'Sale', 'Available',
 5500000, NULL, '2026-04-02');
 
update property 
set propstatus = 'Available'
where propid in ('P011','P013','P015','P017');

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P011', 21, 46, 1, 5000000, '2023-03-10', 2.5),
('P013', 22, 48, 1, 4500000, '2023-06-15', 2.0),
('P015', 23, 50, 2, 6000000, '2023-05-12', 2.0),
('P017', 24, 37, 3, 5300000, '2023-07-20', 2.2);

insert into address
(addressid, houseno, streetname, street_number, city, state, pincode)
values
(33, '210A', 'GS Road', 33, 'Guwahati', 'Assam', '781005');

insert into property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
values
('P033', 36, 33, 'Apartment', 2022, 1000, 'East', 2, 'Rent', 'Available',
 NULL, 14000, '2026-04-10');
 
update property 
set propstatus = 'Available'
where propid in ('P001','P003');

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P001', 31, 36, 1, 5500000, '2018-05-10', 2.5),
('P003', 32, 38, 2, 6800000, '2018-07-15', 2.5);

delete from deals
where propid in ('P001','P003')
and year(deal_date)=2026;
select * from address;
select * from deals;

select distinct p. propid,p.ownerid,p.addressid,p.property_type,d.buyerid as newownerid
from property p
join deals d on p.propid = d.propid
where lower(p.purpose)= 'sale';

select *
from property
where propstatus = 'rented';

select a.streetname,count(p.propid) as tot
from property p
join address a on p.addressid = a.addressid
group by a.streetname
order by tot desc;

select p.propid,
       case 
           when d.propid is not null and lower(p.purpose) = 'sale' then 2
           else 1
       end as owner_count
from property p
left join deals d on p.propid = d.propid;

select p.propid,count(d.propid) as deal_count
from property p
join deals d on p.propid = d.propid
group by p.propid
having count(d.propid) > 1;

select p.propid
from property p
left join deals d on p.propid = d.propid
where d.propid is null;

select ownerid,count(*) as tot
from property
group by ownerid;

select ownerid,count(*) as tot
from property
group by ownerid
order by tot desc
limit 1;

select a.streetname , avg(p.rent_price) 
from property p
join address a on p.addressid = a.addressid
where lower(p.purpose) = 'rent'
group by a.streetname;


insert into users values (1,'bhh','y','hhfhf','bfuhf7*/kjfn');

ALTER TABLE users
ADD CONSTRAINT chk_email
CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');

select agentid,count(dealid)
from deals
group by  agentid;

ALTER TABLE agent
DROP COLUMN password_hash;

ALTER TABLE agent
ADD password_hash VARCHAR(15);

ALTER TABLE agent
MODIFY password_hash VARCHAR(64);

UPDATE agent SET password_hash = SHA2('agent1pass',256) WHERE agentid = 1;
UPDATE agent SET password_hash = SHA2('agent2pass',256) WHERE agentid = 2;
UPDATE agent SET password_hash = SHA2('agent3pass',256) WHERE agentid = 3;
UPDATE agent SET password_hash = SHA2('agent4pass',256) WHERE agentid = 4;
UPDATE agent SET password_hash = SHA2('agent5pass',256) WHERE agentid = 5;
UPDATE agent SET password_hash = SHA2('agent6pass',256) WHERE agentid = 6;
UPDATE agent SET password_hash = SHA2('agent7pass',256) WHERE agentid = 7;
UPDATE agent SET password_hash = SHA2('agent8pass',256) WHERE agentid = 8;
UPDATE agent SET password_hash = SHA2('agent9pass',256) WHERE agentid = 9;
UPDATE agent SET password_hash = SHA2('agent10pass',256) WHERE agentid = 10;

drop trigger if exists validate_email_before_insert;
drop trigger if exists validate_email_before_update;

delimiter //

create trigger validate_email_before_insert
before insert on users
for each row
begin
    if new.email not regexp '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' then
        signal sqlstate '45000'
        set message_text = 'invalid email format';
    end if;
end;
//

create trigger validate_email_before_update
before update on users
for each row
begin
    if new.email not regexp '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' then
        signal sqlstate '45000'
        set message_text = 'invalid email format';
    end if;
end;
//

delimiter ;

drop trigger if exists validate_propid_before_insert;
drop trigger if exists validate_propid_before_update;

delimiter //

create trigger validate_propid_before_insert
before insert on property
for each row
begin
    if new.propid is null or trim(new.propid) = '' then
        signal sqlstate '45000'
        set message_text = 'property id cannot be empty';
    end if;
end;
//

create trigger validate_propid_before_update
before update on property
for each row
begin
    if new.propid is null or trim(new.propid) = '' then
        signal sqlstate '45000'
        set message_text = 'property id cannot be empty';
    end if;
end;
//

delimiter ;

delimiter //

create trigger validate_propid_sequence_before_insert
before insert on property
for each row
begin
    if new.propid is null 
       or trim(new.propid) = '' 
       or new.propid not regexp '^p[0-9]{3}$' then
        signal sqlstate '45000'
        set message_text = 'propid must be like p001 (non-empty, 3 digits)';
    end if;

    if exists (select 1 from property where propid = new.propid) then
        signal sqlstate '45000'
        set message_text = 'propid already exists';
    end if;
end;
//

create trigger validate_propid_sequence_before_update
before update on property
for each row
begin
    if new.propid is null 
       or trim(new.propid) = '' 
       or new.propid not regexp '^p[0-9]{3}$' then
        signal sqlstate '45000'
        set message_text = 'propid must be like p001 (non-empty, 3 digits)';
    end if;
end;
//

delimiter ;