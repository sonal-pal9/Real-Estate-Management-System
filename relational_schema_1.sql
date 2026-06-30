create database realestatess;
use realestatess;

create table users(
    userid int primary key auto_increment,
    firstname varchar(50) not null,
    middlename varchar(50),
    lastname varchar(50),
    email varchar(100) unique not null
);

create table phone(
    userid int,
    phoneno varchar(15) ,
    primary key(userid, phoneno),
    foreign key(userid) references users(userid)
    on delete cascade
);

create table agent(
    agentid int primary key,
    licenseno varchar(10) unique not null,
    joining_date date not null,
    rating decimal(3,2),
    foreign key(agentid) references users(userid)
);

create table address(
    addressid int  primary key,
    houseno varchar(5),
    streetname varchar(30) not null,
    street_number int,
    city varchar(30) not null,
    state varchar(30) not null,
    pincode varchar(6) not null
);

create table property(
    propid varchar(10) primary key,
    ownerid int not null,
    addressid int  not null,
    property_type varchar(15)not null,
    construction_year int,
    areasqft double not null,
    facing_dir varchar(15) ,
    num_bedrooms int,
    purpose varchar(15) not null,
    propstatus varchar(15) not null,
    sale_price decimal(12,2),
    rent_price decimal(12,2),
    listed_date date not null,

    foreign key(ownerid) references users(userid),
    foreign key(addressid) references address(addressid)
);

create table deals(
    dealid int primary key auto_increment,
    propid varchar(10) not null,
    buyerid int not null,
    ownerid int not null,
    agentid int not null,
    deal_price decimal(12,2) not null,
    deal_date date not null,
    commission_rate decimal(5,2) not null,

    foreign key(propid) references property(propid),
    foreign key(buyerid) references users(userid),
    foreign key(ownerid) references users(userid),
    foreign key(agentid) references agent(agentid)
);

INSERT INTO users (firstname, middlename, lastname, email) VALUES
('Aarav', 'K', 'Sharma', 'aarav1@gmail.com'),
('Vivaan', 'R', 'Patel', 'vivaan2@gmail.com'),
('Aditya', 'M', 'Reddy', 'aditya3@gmail.com'),
('Vihaan', 'S', 'Gupta', 'vihaan4@gmail.com'),
('Arjun', 'T', 'Kumar', 'arjun5@gmail.com'),
('Sai', 'P', 'Verma', 'sai6@gmail.com'),
('Krishna', 'D', 'Mehta', 'krishna7@gmail.com'),
('Ishaan', 'N', 'Joshi', 'ishaan8@gmail.com'),
('Rohan', 'L', 'Nair', 'rohan9@gmail.com'),
('Rahul', 'V', 'Singh', 'rahul10@gmail.com'),

('Priya', 'K', 'Shah', 'priya11@gmail.com'),
('Ananya', 'R', 'Rao', 'ananya12@gmail.com'),
('Sneha', 'M', 'Iyer', 'sneha13@gmail.com'),
('Pooja', 'S', 'Naidu', 'pooja14@gmail.com'),
('Kavya', 'T', 'Yadav', 'kavya15@gmail.com'),
('Meera', 'P', 'Agarwal', 'meera16@gmail.com'),
('Diya', 'D', 'Kapoor', 'diya17@gmail.com'),
('Riya', 'N', 'Malhotra', 'riya18@gmail.com'),
('Neha', 'L', 'Saxena', 'neha19@gmail.com'),
('Aisha', 'V', 'Chopra', 'aisha20@gmail.com'),

('Raj', 'K', 'Bansal', 'raj21@gmail.com'),
('Aman', 'R', 'Goel', 'aman22@gmail.com'),
('Karan', 'M', 'Sethi', 'karan23@gmail.com'),
('Manoj', 'S', 'Pillai', 'manoj24@gmail.com'),
('Varun', 'T', 'Mishra', 'varun25@gmail.com'),
('Nikhil', 'P', 'Desai', 'nikhil26@gmail.com'),
('Suresh', 'D', 'Kulkarni', 'suresh27@gmail.com'),
('Harsha', 'N', 'Rana', 'harsha28@gmail.com'),
('Deepak', 'L', 'Tiwari', 'deepak29@gmail.com'),
('Vikas', 'V', 'Dubey', 'vikas30@gmail.com'),

('Ritu', 'K', 'Bose', 'ritu31@gmail.com'),
('Shreya', 'R', 'Soni', 'shreya32@gmail.com'),
('Naina', 'M', 'Bhat', 'naina33@gmail.com'),
('Tanvi', 'S', 'Gill', 'tanvi34@gmail.com'),
('Ira', 'T', 'Puri', 'ira35@gmail.com'),

('Sanjay', 'P', 'Khanna', 'sanjay36@gmail.com'),
('Mukesh', 'D', 'Arora', 'mukesh37@gmail.com'),
('Ramesh', 'N', 'Jain', 'ramesh38@gmail.com'),
('Mahesh', 'L', 'Bedi', 'mahesh39@gmail.com'),
('Dinesh', 'V', 'Suri', 'dinesh40@gmail.com'),
('Geeta', 'K', 'Bajaj', 'geeta41@gmail.com'),
('Seema', 'R', 'Lal', 'seema42@gmail.com'),
('Rekha', 'M', 'Kohli', 'rekha43@gmail.com'),
('Sunita', 'S', 'Madan', 'sunita44@gmail.com'),
('Alka', 'T', 'Dua', 'alka45@gmail.com'),
('Nandini', 'P', 'Vyas', 'nandini46@gmail.com'),
('Bhavna', 'D', 'Trivedi', 'bhavna47@gmail.com'),
('Komal', 'N', 'Panda', 'komal48@gmail.com'),
('Rashmi', 'L', 'Sen', 'rashmi49@gmail.com'),
('Jyoti', 'V', 'Bora', 'jyoti50@gmail.com');


INSERT INTO agent (agentid, licenseno, joining_date, rating) VALUES
(1, 'LIC1001', '2023-01-10', 4.5),
(2, 'LIC1002', '2023-02-15', 4.2),
(3, 'LIC1003', '2023-03-20', 4.8),
(4, 'LIC1004', '2023-04-12', 4.1),
(5, 'LIC1005', '2023-05-18', 4.6),
(6, 'LIC1006', '2023-06-22', 4.3),
(7, 'LIC1007', '2023-07-11', 4.7),
(8, 'LIC1008', '2023-08-05', 4.0),
(9, 'LIC1009', '2023-09-14', 4.4),
(10, 'LIC1010', '2023-10-01', 4.9);

INSERT INTO phone (userid, phoneno) VALUES
(1, '9876500001'),
(2, '9876500002'),
(3, '9876500003'),
(4, '9876500004'),
(5, '9876500005'),
(6, '9876500006'),
(7, '9876500007'),
(8, '9876500008'),
(9, '9876500009'),
(10, '9876500010'),

(11, '9876500011'),
(12, '9876500012'),
(13, '9876500013'),
(14, '9876500014'),
(15, '9876500015'),
(16, '9876500016'),
(17, '9876500017'),
(18, '9876500018'),
(19, '9876500019'),
(20, '9876500020'),

(21, '9876500021'),
(22, '9876500022'),
(23, '9876500023'),
(24, '9876500024'),
(25, '9876500025'),
(26, '9876500026'),
(27, '9876500027'),
(28, '9876500028'),
(29, '9876500029'),
(30, '9876500030'),

(31, '9876500031'),
(32, '9876500032'),
(33, '9876500033'),
(34, '9876500034'),
(35, '9876500035'),
(36, '9876500036'),
(37, '9876500037'),
(38, '9876500038'),
(39, '9876500039'),
(40, '9876500040'),

(41, '9876500041'),
(42, '9876500042'),
(43, '9876500043'),
(44, '9876500044'),
(45, '9876500045'),
(46, '9876500046'),
(47, '9876500047'),
(48, '9876500048'),
(49, '9876500049'),
(50, '9876500050');

INSERT INTO phone (userid, phoneno) VALUES
 (2, '9988776602'), 
 (5, '9988776605'), 
 (10, '9988776610');
 
INSERT INTO address
(addressid, houseno, streetname, street_number, city, state, pincode)
VALUES
(1, '12A', 'MG Road', 1, 'Hyderabad', 'Telangana', '500001'),
(2, '45B', 'Banjara Hills', 2, 'Hyderabad', 'Telangana', '500034'),
(3, '78C', 'Jubilee Hills', 3, 'Hyderabad', 'Telangana', '500033'),
(4, '22D', 'Ameerpet', 4, 'Hyderabad', 'Telangana', '500016'),
(5, '56E', 'Kukatpally', 5, 'Hyderabad', 'Telangana', '500072'),

(6, '11A', 'Madhapur', 6, 'Hyderabad', 'Telangana', '500081'),
(7, '33B', 'Gachibowli', 7, 'Hyderabad', 'Telangana', '500032'),
(8, '44C', 'Hitech City', 8, 'Hyderabad', 'Telangana', '500081'),
(9, '99D', 'Begumpet', 9, 'Hyderabad', 'Telangana', '500016'),
(10, '65E', 'Secunderabad', 10, 'Hyderabad', 'Telangana', '500003'),

(11, '101', 'Miyapur', 11, 'Hyderabad', 'Telangana', '500049'),
(12, '102', 'Kondapur', 12, 'Hyderabad', 'Telangana', '500084'),
(13, '103', 'Manikonda', 13, 'Hyderabad', 'Telangana', '500089'),
(14, '104', 'Tolichowki', 14, 'Hyderabad', 'Telangana', '500008'),
(15, '105', 'Nallagandla', 15, 'Hyderabad', 'Telangana', '500019'),

(16, '106', 'Chandanagar', 16, 'Hyderabad', 'Telangana', '500050'),
(17, '107', 'LB Nagar', 17, 'Hyderabad', 'Telangana', '500074'),
(18, '108', 'Dilsukhnagar', 18, 'Hyderabad', 'Telangana', '500060'),
(19, '109', 'Uppal', 19, 'Hyderabad', 'Telangana', '500039'),
(20, '110', 'Tarnaka', 20, 'Hyderabad', 'Telangana', '500017'),

(21, '111', 'Habsiguda', 21, 'Hyderabad', 'Telangana', '500007'),
(22, '112', 'Malkajgiri', 22, 'Hyderabad', 'Telangana', '500047'),
(23, '113', 'ECIL', 23, 'Hyderabad', 'Telangana', '500062'),
(24, '114', 'Kompally', 24, 'Hyderabad', 'Telangana', '500014'),
(25, '115', 'Medchal', 25, 'Hyderabad', 'Telangana', '500100'),

(26, '116', 'Shamshabad', 26, 'Hyderabad', 'Telangana', '500409'),
(27, '117', 'Attapur', 27, 'Hyderabad', 'Telangana', '500048'),
(28, '118', 'Mehdipatnam', 28, 'Hyderabad', 'Telangana', '500028'),
(29, '119', 'Masab Tank', 29, 'Hyderabad', 'Telangana', '500028'),
(30, '120', 'Abids', 30, 'Hyderabad', 'Telangana', '500001');

INSERT INTO property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
VALUES

-- 5 SOLD
('P001', 36, 1, 'House', 2018, 1500, 'East', 3, 'Sale', 'Sold', 5500000, NULL, '2026-01-10'),
('P002', 37, 2, 'Apartment', 2020, 1200, 'West', 2, 'Sale', 'Sold', 4200000, NULL, '2026-01-15'),
('P003', 38, 3, 'House', 2017, 1800, 'North', 4, 'Sale', 'Sold', 6800000, NULL, '2026-01-20'),
('P004', 39, 4, 'Apartment', 2021, 1000, 'South', 2, 'Sale', 'Sold', 3900000, NULL, '2026-01-25'),
('P005', 40, 5, 'House', 2019, 1600, 'East', 3, 'Sale', 'Sold', 5900000, NULL, '2026-02-01'),

-- 5 RENTED
('P006', 41, 6, 'Apartment', 2020, 900, 'North', 2, 'Rent', 'Rented', NULL, 18000, '2026-02-05'),
('P007', 42, 7, 'House', 2016, 1400, 'West', 3, 'Rent', 'Rented', NULL, 22000, '2026-02-08'),
('P008', 43, 8, 'Apartment', 2022, 1100, 'East', 2, 'Rent', 'Rented', NULL, 20000, '2026-02-10'),
('P009', 44, 9, 'House', 2018, 1700, 'South', 4, 'Rent', 'Rented', NULL, 25000, '2026-02-12'),
('P010', 45, 10, 'Apartment', 2021, 950, 'West', 2, 'Rent', 'Rented', NULL, 19000, '2026-02-14'),

-- 20 AVAILABLE
('P011', 46, 11, 'House', 2019, 1550, 'East', 3, 'Sale', 'Available', 5600000, NULL, '2026-02-20'),
('P012', 47, 12, 'Apartment', 2020, 1050, 'North', 2, 'Rent', 'Available', NULL, 17000, '2026-02-21'),
('P013', 48, 13, 'House', 2017, 1650, 'West', 3, 'Sale', 'Available', 6100000, NULL, '2026-02-22'),
('P014', 49, 14, 'Apartment', 2021, 980, 'South', 2, 'Rent', 'Available', NULL, 16000, '2026-02-23'),
('P015', 50, 15, 'House', 2018, 1750, 'East', 4, 'Sale', 'Available', 7200000, NULL, '2026-02-24'),

('P016', 36, 16, 'Apartment', 2022, 1150, 'North', 2, 'Rent', 'Available', NULL, 21000, '2026-02-25'),
('P017', 37, 17, 'House', 2019, 1450, 'West', 3, 'Sale', 'Available', 5300000, NULL, '2026-02-26'),
('P018', 38, 18, 'Apartment', 2020, 1000, 'South', 2, 'Rent', 'Available', NULL, 17500, '2026-02-27'),
('P019', 39, 19, 'House', 2016, 1850, 'East', 4, 'Sale', 'Available', 7500000, NULL, '2026-02-28'),
('P020', 40, 20, 'Apartment', 2021, 970, 'West', 2, 'Rent', 'Available', NULL, 18500, '2026-03-01'),

('P021', 41, 21, 'House', 2017, 1600, 'North', 3, 'Sale', 'Available', 5800000, NULL, '2026-03-02'),
('P022', 42, 22, 'Apartment', 2020, 1020, 'East', 2, 'Rent', 'Available', NULL, 16500, '2026-03-03'),
('P023', 43, 23, 'House', 2018, 1720, 'South', 4, 'Sale', 'Available', 6900000, NULL, '2026-03-04'),
('P024', 44, 24, 'Apartment', 2022, 1080, 'West', 2, 'Rent', 'Available', NULL, 19500, '2026-03-05'),
('P025', 45, 25, 'House', 2019, 1580, 'East', 3, 'Sale', 'Available', 6000000, NULL, '2026-03-06'),

('P026', 46, 26, 'Apartment', 2021, 940, 'North', 2, 'Rent', 'Available', NULL, 15000, '2026-03-07'),
('P027', 47, 27, 'House', 2017, 1820, 'West', 4, 'Sale', 'Available', 7100000, NULL, '2026-03-08'),
('P028', 48, 28, 'Apartment', 2020, 990, 'South', 2, 'Rent', 'Available', NULL, 17200, '2026-03-09'),
('P029', 49, 29, 'House', 2018, 1680, 'East', 3, 'Sale', 'Available', 6200000, NULL, '2026-03-10'),
('P030', 50, 30, 'Apartment', 2022, 1120, 'West', 2, 'Rent', 'Available', NULL, 20500, '2026-03-11');


INSERT INTO deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
VALUES
('P001', 11, 36, 1, 5500000.00, '2026-03-15', 2.50),
('P002', 12, 37, 2, 4200000.00, '2026-03-16', 2.00),
('P003', 13, 38, 3, 6800000.00, '2026-03-17', 2.75),
('P004', 14, 39, 4, 3900000.00, '2026-03-18', 2.25),
('P005', 15, 40, 5, 5900000.00, '2026-03-19', 2.50),

('P006', 16, 41, 6, 18000.00, '2026-03-20', 1.50),
('P007', 17, 42, 7, 22000.00, '2026-03-21', 1.75),
('P008', 18, 43, 8, 20000.00, '2026-03-22', 1.50),
('P009', 19, 44, 9, 25000.00, '2026-03-23', 1.80),
('P010', 20, 45, 10, 19000.00, '2026-03-24', 1.60);


select * from users;
select * from agent;
select * from phone;
select * from address;
select * from property;
select * from deals;

SELECT propstatus, COUNT(*) 
 FROM property 
 GROUP BY propstatus;
 


SELECT d.dealid, d.propid, d.deal_price, d.deal_date,
       b.firstname AS buyer_name,
       s.firstname AS owner_name,
       a.agentid
FROM deals d
JOIN users b ON d.buyerid = b.userid
JOIN users s ON d.ownerid = s.userid
JOIN agent a ON d.agentid = a.agentid;


-- =========================
-- property insert trigger
-- =========================

drop trigger if exists trg_property_before_insert;

delimiter //

create trigger trg_property_before_insert
before insert on property
for each row
begin
    -- validate purpose
    if lower(new.purpose) not in ('sale', 'rent') then
        signal sqlstate '45000'
        set message_text = 'Purpose must be Sale or Rent';
    end if;

    -- price validation: both cannot be null
    if new.sale_price is null and new.rent_price is null then
        signal sqlstate '45000'
        set message_text = 'Both sale price and rent price cannot be NULL';
    end if;

    -- price validation: both cannot be entered together
    if new.sale_price is not null and new.rent_price is not null then
        signal sqlstate '45000'
        set message_text = 'Cannot enter both sale price and rent price together';
    end if;

    -- purpose-specific validation
    if lower(new.purpose) = 'sale' then
        
        if new.sale_price is null then
            signal sqlstate '45000'
            set message_text = 'Sale property must have sale price';
        end if;

        if new.rent_price is not null then
            signal sqlstate '45000'
            set message_text = 'Rent price must be NULL for sale property';
        end if;

        if lower(new.propstatus) not in ('available', 'sold') then
            signal sqlstate '45000'
            set message_text = 'For Sale property, status must be Available or Sold';
        end if;

    elseif lower(new.purpose) = 'rent' then
        
        if new.rent_price is null then
            signal sqlstate '45000'
            set message_text = 'Rent property must have rent price';
        end if;

        if new.sale_price is not null then
            signal sqlstate '45000'
            set message_text = 'Sale price must be NULL for rent property';
        end if;

        if lower(new.propstatus) not in ('available', 'rented') then
            signal sqlstate '45000'
            set message_text = 'For Rent property, status must be Available or Rented';
        end if;

    end if;

    -- positive price validation
    if new.sale_price is not null and new.sale_price <= 0 then
        signal sqlstate '45000'
        set message_text = 'Sale price must be positive';
    end if;

    if new.rent_price is not null and new.rent_price <= 0 then
        signal sqlstate '45000'
        set message_text = 'Rent price must be positive';
    end if;

end //

delimiter ;

insert into property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
values
('p101', 36, 1, 'house', 2020,
 1500, 'east', 3, 'lease', 'available',
 5000000, 20000, '2026-04-06');

 
insert into property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
values
('p102', 36, 1, 'house', 2020,
 1500, 'east', 3, 'sale', 'available',
 -5000000, null, '2026-04-06');
 
 insert into property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
values
('p103', 36, 1, 'house', 2020,
 1500, 'east', 3, 'sale', 'available',
 5000000, 20000, '2026-04-06');
 
  
 INSERT INTO property
(propid, ownerid, addressid, property_type, construction_year,
 areasqft, facing_dir, num_bedrooms, purpose, propstatus,
 sale_price, rent_price, listed_date)
VALUES
('P034', 36, 1, 'House', 2020, 1500, 'East', 3,
 'Sale', 'Available', 5000000, NULL, '2026-04-06');
 
select * from property where propid = 'P034';

-- =========================
-- property update trigger
-- =========================

drop trigger if exists trg_property_before_update;

delimiter //

create trigger trg_property_before_update
before update on property
for each row
begin
    -- validate purpose
    if lower(new.purpose) not in ('sale', 'rent') then
        signal sqlstate '45000'
        set message_text = 'Purpose must be Sale or Rent';
    end if;

    -- both prices cannot be NULL
    if new.sale_price is null and new.rent_price is null then
        signal sqlstate '45000'
        set message_text = 'Both sale price and rent price cannot be NULL';
    end if;

    -- both prices cannot be entered together
    if new.sale_price is not null and new.rent_price is not null then
        signal sqlstate '45000'
        set message_text = 'Cannot enter both sale price and rent price together';
    end if;

    -- purpose-specific checks
    if lower(new.purpose) = 'sale' then

        if new.sale_price is null then
            signal sqlstate '45000'
            set message_text = 'Sale property must have sale price';
        end if;

        if new.rent_price is not null then
            signal sqlstate '45000'
            set message_text = 'Rent price must be NULL for sale property';
        end if;

        if lower(new.propstatus) not in ('available', 'sold') then
            signal sqlstate '45000'
            set message_text = 'For Sale property, status must be Available or Sold';
        end if;

    elseif lower(new.purpose) = 'rent' then

        if new.rent_price is null then
            signal sqlstate '45000'
            set message_text = 'Rent property must have rent price';
        end if;

        if new.sale_price is not null then
            signal sqlstate '45000'
            set message_text = 'Sale price must be NULL for rent property';
        end if;

        if lower(new.propstatus) not in ('available', 'rented') then
            signal sqlstate '45000'
            set message_text = 'For Rent property, status must be Available or Rented';
        end if;

    end if;

    -- positive price validation
    if new.sale_price is not null and new.sale_price <= 0 then
        signal sqlstate '45000'
        set message_text = 'Sale price must be positive';
    end if;

    if new.rent_price is not null and new.rent_price <= 0 then
        signal sqlstate '45000'
        set message_text = 'Rent price must be positive';
    end if;

end //

delimiter ;


update property
set purpose = 'rent',
    sale_price = 5500000,
    rent_price = 20000
where propid = 'P011';


update property
set sale_price = null,
    rent_price = null
where propid = 'P011';

-- =========================
-- deals insert validation
-- =========================

drop trigger if exists trg_deals_before_insert;

delimiter //

create trigger trg_deals_before_insert
before insert on deals
for each row
begin
    declare prop_status varchar(20);
    declare prop_owner int;

    if new.buyerid = new.ownerid then
        signal sqlstate '45000'
        set message_text = 'buyer and owner cannot be same';
    end if;

    select propstatus, ownerid
    into prop_status, prop_owner
    from property
    where propid = new.propid;

    if lower(prop_status) <> 'available' then
        signal sqlstate '45000'
        set message_text = 'property not available';
    end if;

    if new.ownerid <> prop_owner then
        signal sqlstate '45000'
        set message_text = 'owner must be actual property owner';
    end if;
end //

delimiter ;

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('p101', 2, 2, 1, 5000000, '2026-04-06', 2.5);

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P001', 11, 36, 1, 5500000, '2026-04-07', 2.5);

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P011', 11, 47, 1, 5600000, '2026-04-07', 2.5);

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P999', 11, 46, 1, 5600000, '2026-04-07', 2.5);


-- =========================
-- after deal insert
-- =========================

drop trigger if exists trg_after_deal;

delimiter //

create trigger trg_after_deal
after insert on deals
for each row
begin
    declare purp varchar(15);

    select purpose
    into purp
    from property
    where propid = new.propid;

    if lower(purp) = 'sale' then
        update property
        set propstatus = 'sold'
        where propid = new.propid;

    elseif lower(purp) = 'rent' then
        update property
        set propstatus = 'rented'
        where propid = new.propid;
    end if;
end //

delimiter ;

select propid, purpose, propstatus
from property
where propid = 'P011';

delete from deals
where propid = 'P011';

insert into deals
(propid, buyerid, ownerid, agentid, deal_price, deal_date, commission_rate)
values
('P011', 11, 46, 1, 5600000, '2026-04-07', 2.5);

-- =========================
-- before deal update
-- =========================

drop trigger if exists  trg_check_owner_seller_update;

delimiter //

create trigger trg_check_owner_seller_update
before update on deals
for each row
begin
    declare prop_owner int;

    select ownerid
    into prop_owner
    from property
    where propid = new.propid;

    if new.ownerid <> prop_owner then
        signal sqlstate '45000'
        set message_text = 'Seller must be the owner of the property';
    end if;
end //

delimiter ;


