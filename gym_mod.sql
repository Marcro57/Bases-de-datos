-- 1. Add tier at equipment
alter table EQUIPMENT add column tier varchar(20) not null;
alter table EQUIPMENT add constraint CH_tier check (tier in ('Free', 'Normal', 'Premium'));

-- 2. Change restriction quantity to >=3
alter table EQUIPMENT drop check CH_quantity;
alter table EQUIPMENT add constraint CH_quantity check (quantity >=3);

-- 3. Register date later than 13/03/2026
alter table CLIENT add constraint CH_client check (reg_date > '2026-03-13');

-- 4. Start hour between 6AM and 9PM
alter table RENT modify start_date timestamp;
alter table RENT add constraint CH_time check (hour(start_date) >= 6
                                              and hour(start_date) < 21);

-- 5. Remove previous quantity constraint
alter table EQUIPMENT drop constraint CH_quantity;

-- 6. Remove phone column from client
alter table CLIENT drop column phone;

-- 7. Two equipment can't have the same name
alter table EQUIPMENT add constraint unique_name unique (name);

-- 8. Change PK of RENT to (client_id, equipment_id)
alter table RENT drop primary key;
alter table RENT add constraint pk_rent primary key (client_id, equipment_id);

-- 10. Rename CLIENT to MEMBER
alter table CLIENT rename to MEMBER;

-- 11. Remove RENT table
drop table RENT;

-- 12 Create a user with your name and a password. Give SELECT and INSERT privileges on the EQUIPMENT table to that user
create user 'marc' identified by 'Task02';
grant SELECT on EQUIPMENT to marc;
grant INSERT on EQUIPMENT to marc;