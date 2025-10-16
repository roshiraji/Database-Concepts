/* Assignment 10 Roshini Rajimon */
USE cruise;

select user();

CREATE USER 'karin'@'localhost'
IDENTIFIED BY 'cgs2545$%';

SELECT host, user, select_priv, insert_priv, update_priv, delete_priv, create_priv, drop_priv FROM mysql.user;

GRANT SELECT, INSERT, UPDATE ON cruise.* TO 'karin'@'localhost'; 

SHOW GRANTS FOR karin@localhost; 

system mysql -u karin -p
-- cgs2545$%

USE cruise;

DELETE FROM timesheet;

/* End of Assignment 10 Roshini Rajimon */

/* Assignment 9 Roshini Rajimon */
USE cruise;

CREATE TABLE timesheet (
    ID INT NOT NULL AUTO_INCREMENT,
    crewID INT NOT NULL,
    sun INT NOT NULL DEFAULT 0,
    mon INT NOT NULL DEFAULT 0,
    tues INT NOT NULL DEFAULT 0,
    wed INT NOT NULL DEFAULT 0,
    thurs INT NOT NULL DEFAULT 0,
    fri INT NOT NULL DEFAULT 0,
    sat INT NOT NULL DEFAULT 0,
    PRIMARY KEY(ID),
    FOREIGN KEY (crewId) REFERENCES crew (ID)
);

INSERT INTO timesheet(crewId, sun, mon, tues, wed, thurs, fri, sat) VALUES
(25, 12, 0, 12, 0, 4, 12, 0),
(13, 7, 4, 9, 0, 0, 10, 3),
(27, 0, 12, 6, 10, 6, 8, 0),
(36, 8, 8, 0, 0, 8, 10, 6),
(12, 0, 8, 8, 8, 8, 8, 0),
(29, 12, 0, 12, 0, 4, 12, 0),
(32, 0, 12, 6, 10, 6, 8, 0),
(4, 10, 8, 0, 0, 8, 10, 10),
(20, 8, 8, 0, 0, 8, 10, 6),
(14, 12, 0, 12, 0, 4, 12, 0),
(21, 8, 8, 0, 0, 8, 10, 6),
(16, 12, 0, 12, 0, 4, 12, 0),
(34, 0, 8, 8, 8, 8, 8, 0),
(7, 12, 0, 12, 0, 4, 12, 0),
(10, 6, 6, 6, 6, 6, 5, 0),
(39, 0, 8, 8, 8, 8, 8, 0),
(30, 10, 8, 0, 0, 8, 10, 10),
(38, 7, 4, 9, 0, 0, 10, 3),
(37, 6, 6, 6, 6, 6, 5, 0),
(5, 6, 6, 6, 6, 6, 5, 0),
(40, 10, 8, 0, 0, 8, 10, 10),
(15, 7, 4, 9, 0, 0, 10, 3),
(31, 10, 8, 0, 0, 8, 10, 10),
(11, 10, 8, 0, 0, 8, 10, 10),
(24, 7, 4, 9, 0, 0, 10, 3),
(35, 8, 8, 0, 0, 8, 10, 6),
(28, 12, 0, 12, 0, 4, 12, 0),
(6, 0, 8, 8, 8, 8, 8, 0),
(17, 10, 8, 0, 0, 8, 10, 10),
(18, 0, 8, 8, 8, 8, 8, 0),
(23, 6, 6, 6, 6, 6, 5, 0),
(1, 0, 12, 6, 10, 6, 8, 0),
(2, 0, 8, 8, 8, 8, 8, 0),
(8, 8, 8, 0, 0, 8, 10, 6),
(9, 0, 12, 6, 10, 6, 8, 0),
(26, 0, 12, 6, 10, 6, 8, 0),
(22, 6, 6, 6, 6, 6, 5, 0),
(33, 0, 12, 6, 10, 6, 8, 0),
(3, 6, 6, 6, 6, 6, 5, 0),
(19, 0, 8, 8, 8, 8, 8, 0);

CREATE VIEW timesheetView AS
SELECT CONCAT(c.firstName, ' ', c.lastName) AS "Crew Member", (t.sun + t.mon + t.tues + t.wed + t.thurs + t.fri + t.sat) AS "Hours"
    FROM crew c, timesheet t
WHERE c.ID = t.crewID
ORDER BY c.lastname;

/* End of Assignment 9 Roshini Rajimon */
/* Assignment 8 Roshini Rajimon */
USE cruise;

CREATE TABLE crewExcursion (
    crewId INT NOT NULL,
    excursionId INT NOT NULL,
    PRIMARY KEY (crewId, excursionId),
    FOREIGN KEY (crewId) REFERENCES crew (ID),
    FOREIGN KEY (excursionId) REFERENCES excursion (ID)
);

INSERT INTO crewExcursion (crewId, excursionId)
VALUES 
(16, 8),
(29, 6),
(31, 11),
(32, 3),
(16, 10),
(29, 9),
(32, 9),
(31, 2),
(32, 1),
(16, 7),
(29, 4),
(31, 5);

CREATE VIEW crewPositionView AS
SELECT CONCAT(c.firstName, ' ', c.lastName) AS "Crew Member", c.phone AS "Crew Phone", p.description AS "Crew Position"
    FROM crew c, position p, crewPosition cp
WHERE cp.crewId = c.id
    AND cp.positionId = p.id
ORDER BY p.description, c.lastname;

CREATE VIEW excursionView AS
SELECT e.name AS "Excursion", s.exSize AS "Size", t.exType AS "Type", f.offering AS "Food/Beverage", a.exLevel AS "Activity Level", e.durationMinutes AS "Duration in Minutes", e.price AS "PRICE"
    FROM excursion e, foodBeverage f, type t, size s, activityLevel a
WHERE e.activityLevelId = a.id
    AND e.foodBeverageId = f.id
    AND e.sizeId = s.id
    AND e.typeId = t.id
ORDER BY a.exLevel;


CREATE VIEW bookedExcursionView AS
SELECT CONCAT(c.firstName, ' ', c.lastName) AS "Crew Member", CONCAT(p.firstName, ' ', p.lastName) AS "Passenger", e.name AS "Excursion", f.offering AS "Food/Beverage", e.durationMinutes AS "Duration in Minutes"
    FROM crew c, passenger p, excursion e, passengerExcursion pe, foodBeverage f, crewExcursion ce
WHERE e.foodBeverageId = f.ID
    AND pe.excursionId = e.ID
    AND ce.excursionId = e.ID
    AND pe.passengerId = p.ID
    AND ce.crewId = c.ID
ORDER BY e.name;

/* End of Assignment 8 Roshini Rajimon */
/* Assignment 7 Roshini Rajimon */
USE cruise;

UPDATE type
    SET exType = 'Cultural'
WHERE ID = 17;

CREATE TABLE passengerExcursion (
    passengerId INT NOT NULL,
    excursionId INT NOT NULL,
    PRIMARY KEY (passengerId, excursionId),
    FOREIGN KEY (passengerId) REFERENCES passenger (ID),
    FOREIGN KEY (excursionId) REFERENCES excursion (ID)
);

INSERT INTO type (exType) VALUES
('Cuisine'),
('Active'),
('Water'),
('Beach');

INSERT INTO size (exSize) VALUES
('Private');

INSERT INTO activityLevel (exLevel) VALUES
('Difficult');

INSERT INTO foodBeverage (offering) VALUES
('None'),
('Snack'),
('Coffee Included'),
('Salmon Bake'), 
('Buffet Included'),
('Lunch is Included'),
('Beverages Included');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Exclusive Juneau City and Mendenhall Glacier Tour', 'This half day program will give you a city orientation and a visit to the Mendenhall Glacier and visitors center.', 1, 1, 2, 2, '180', '75.00');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Whales and Mendenhall Glacier', 'Alaska spectacular marine life and one of its best known glaciers all in a half day (program on a boat holding a maximum of 40 guests. Whale viewing is guaranteed.', 1, 1, 3, 1, '280', '225.00');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Best of Juneau', 'Combine whale watching, a salmon bake, and views of the Mendenhall Glacier in this Juneau combination.', 1, 3, 5, 2, '375', '223.00');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Mendenhall Lake Kayak and Salmon Bake', 'Kayak into the breathtaking glacial waters of Mendenhall Lake and allow your senses to absorb the beauty this majestic place has to offer.', 2, 4, 7, 1, '300', '293.00');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Mendenhall Glacier Trek', 'For the hearty and experienced hiker, come along for glacier trekking on the Mendenhall Glacier!', 2, 4, 3, 3, '480', '257.00');

INSERT INTO excursion (name, description, sizeId, typeId, foodBeverageId, activityLevelId, durationMinutes, price)
VALUES
('Helicopter Dog Sledding Extended Tour', 'This is a "once in a lifetime" tour. The helicopter flight is only one part of this legendary experience that includes flying over the Juneau Icefield to the dog camp and then experiencing a kennel tour and a dogsled ride. Choose this extended adventure for more time at the glacier!', 2, 4, 1, 2, '220', '832.00');

INSERT INTO passengerExcursion (passengerId, excursionId)
VALUES
(27, 3),
(32, 8),
(8, 4),
(22, 11),
(15, 7),
(7, 1),
(2, 2),
(31, 11),
(16, 5),
(5, 1),
(30, 5),
(12, 1),
(35, 8),
(20, 6),
(23, 3),
(11, 4),
(19, 6),
(28, 7),
(1, 2);

SELECT p.firstname, p.lastname, e.name, s.exSize, t.exType, f.offering, a.exLevel, e.durationMinutes, e.price
    FROM passenger p, passengerExcursion pe, excursion e, foodBeverage f, type t, size s,
    activityLevel a
WHERE e.activityLevelId = a.id
    AND e.foodBeverageId = f.id
    AND e.sizeId = s.id
    AND e.typeId = t.id
    AND pe.passengerId = p.ID
    AND pe.excursionId = e.ID;
ORDER BY e.name, p.lastName;

/*End of assignment 7 Roshini Rajimon */
/* Assignment 6 Roshini Rajimon */
USE cruise;

CREATE TABLE activityLevel (
    ID int NOT NULL AUTO_INCREMENT,
    exLevel varchar(25) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

CREATE TABLE size (
    ID int NOT NULL AUTO_INCREMENT,
    exSize varchar(25) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

CREATE TABLE type (
    ID int NOT NULL AUTO_INCREMENT,
    exType varchar(25) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

CREATE TABLE foodBeverage (
    ID int NOT NULL AUTO_INCREMENT,
    offering varchar(25) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

insert into activityLevel (exLevel)
select distinct activityLevel from excursion;

insert into size (exSize)
select distinct size from excursion;

insert into type (exType)
select distinct type from excursion;

insert into foodBeverage (offering)
select distinct foodBeverage from excursion;

UPDATE excursion
SET activityLevel = 1
WHERE activityLevel = 'Moderate';

UPDATE excursion
SET activityLevel = 2
WHERE activityLevel = 'Easy';

UPDATE excursion
SET size = 1
WHERE size = 'Standard';

UPDATE excursion
SET size = 2
WHERE size = 'Small';

UPDATE excursion
SET type = 1
WHERE type = 'Scenic';

UPDATE excursion
SET type = 2
WHERE type = 'Cultural, Scenic';

UPDATE excursion
SET foodBeverage = 1;

ALTER TABLE excursion
MODIFY COLUMN activityLevel INT NOT NULL;

ALTER TABLE excursion
MODIFY COLUMN size INT NOT NULL;

ALTER TABLE excursion
MODIFY COLUMN type INT NOT NULL;

ALTER TABLE excursion
MODIFY COLUMN foodBeverage INT NOT NULL;

ALTER TABLE excursion
RENAME COLUMN activityLevel TO activityLevelId;

ALTER TABLE excursion
RENAME COLUMN size TO sizeId;

ALTER TABLE excursion
RENAME COLUMN type TO typeId;

ALTER TABLE excursion
RENAME COLUMN foodBeverage TO foodBeverageId;

ALTER TABLE excursion
    ADD FOREIGN KEY (activityLevelId) REFERENCES activityLevel(ID);
    
ALTER TABLE excursion
    ADD FOREIGN KEY (sizeId) REFERENCES size(ID);
    
ALTER TABLE excursion
    ADD FOREIGN KEY (typeId) REFERENCES type(ID);
    
ALTER TABLE excursion
    ADD FOREIGN KEY (foodBeverageId) REFERENCES foodBeverage(ID);

SELECT e.id, e.name, s.exSize, t.exType, f.offering, a.exLevel, e.durationMinutes, e.price
FROM excursion e, foodBeverage f, type t, size s, activityLevel a
WHERE e.activityLevelId = a.id
    AND e.foodBeverageId = f.id
    AND e.sizeId = s.id
    AND e.typeId = t.id;

/*End of Assignment 6 Roshini Rajimon */

/* Assignment 5 Roshini Rajimon */

INSERT INTO cityState (city, state, zipCode)
VALUES
('Vicksburg', 'MS', '39180'),
('Ballston Spa', 'NY', '12020'),
('Chillicothe', 'OH', '45601'),
('Chesterfield', 'VA', '23832'),
('Santa Cruz', 'CA', '95060'),
('Mooresville', 'NC', '28115'),
('Waldorf', 'MD', '20601'),
('Havertown', 'PA', '19083'),
('Indian Trail', 'NC', '28079'),
('Noblesville', 'IN', '46060'),
('Paterson', 'NJ', '07501'),
('Trumbull', 'CT', '06611');

INSERT INTO crew (firstName, lastName, address, zipCode, phone, email)
VALUES
('Raheem', 'Montgomery', '71 Paris Hill Rd.', '39180', '4134849795', 'rmontgomery@cruise.com'),
('Leo', 'Bird', '201 Eagle Dr.', '12020', '7747829407', 'lbird@cruise.com'),
('Oliwier', 'Barnett', '81 Cedar Swamp St.', '39180', '2764343958', 'obarnett@cruise.com'),
('Fern', 'Garner', '37 Gartner Court', '12020', '2256254378', 'fgarner@cruise.com'),
('Dawson', 'Marquez', '90 Mammoth Street', '45601', '7634882879', 'dmarquez@cruise.com'),
('Raja', 'Glass', '7918 Talbot Ave.', '45601', '2319969540', 'rglass@cruise.com'),
('Alissa', 'Ortiz', '7756 Fulton Court', '23832', '2397268929', 'aortiz@cruise.com'),
('Nicholas', 'Pena', '8123 Race Ave.', '95060', '7815242242', 'npena@cruise.com'),
('Harvey', 'West', '9 Cherry Ave', '23832', '7326232762', 'hwest@cruise.com'),
('Aamina', 'Dillon', '9 West Boston Lane', '95060', '2035745299', 'adillon@cruise.com'),
('Louis', 'Giles', '598 North Road', '28115', '2708583758', 'lgiles@cruise.com'),
('Krystal', 'Walters', '583 North Nichols Street', '95060', '3232591832', 'kwalters@cruise.com'),
('Alexa', 'Preston', '9227 North Bow Ridge Street', '28115', '4098496634', 'apreston@cruise.com'),
('Rebekah', 'Morgan', '9437 East 6th Street', '20601', '6073928343', 'rmorgan@cruise.com'),
('Ethan', 'Ali', '167 NE. Depot Dr.', '28115', '2245499884', 'eali@cruise.com'),
('Malik', 'Vincent', '312 Colonial Ave.', '19083', '9149573014', 'mvincent@cruise.com'),
('Sara', 'Barron', '9064 E. Swanson St.', '20601', '8707743244', 'sbarron@cruise.com'),
('Lyra', 'Murphy', '400 Nut Swamp Drive', '19083', '3527673126', 'lmurphy@cruise.com'),
('Awais', 'Carrillo', '225 South Manhattan Street', '28079', '6369577670', 'acarrillo@cruise.com'),
('Kaya', 'Hodge', '9572 William Lane', '46060', '2125271561', 'khodge@cruise.com'),
('Jemima', 'Miller', '9290 Indian Spring Rd.', '28079', '6206673264', 'jmiller@cruise.com'),
('Laila', 'Christensen', '15 Rose Avenue', '07501', '9017396978', 'lchristensen@cruise.com'),
('Honey', 'Warren', '7946 Leeton Ridge Street', '06611', '5858531050', 'hwarren@cruise.com'),
('Brodie', 'Gordon', '71 Jackson Ave.', '46060', '9016899813', 'bgordon@cruise.com'),
('Lauren', 'Morton', '7931 Rockaway Street', '28079', '4476721422', 'lmorton@cruise.com'),
('Ty', 'Bell', '921 Brook St.', '07501', '2393336881', 'tbell@cruise.com'),
('Floyd', 'Johns', '2 Shore Street', '06611', '4065842872', 'fjohns@cruise.com'),
('Mathew', 'Horton', '1 Rockland Ave.', '46060', '7195789907', 'mhorton@cruise.com'),
('Ernest', 'Higgins', '451 Marshall Lane', '06611', '7637651247', 'ehiggins@cruise.com'),
('Kamil', 'Lozano', '75 N. Golden Star Street', '07501', '7638554744', 'klozano@cruise.com');

INSERT INTO crewPosition 
VALUES
(11, 4),
(20, 5),
(26, 7),
(33, 7),
(38, 7),
(13, 8),
(15, 8),
(27, 9),
(18, 10),
(35, 10),
(19, 11),
(17, 12),
(22, 13),
(30, 13),
(37, 13),
(40, 14),
(24, 15),
(36, 15),
(14, 17),
(25, 17),
(28, 18),
(12, 19),
(34, 19),
(21, 20),
(23, 21),
(39, 22),
(16, 23),
(29, 23),
(31, 23),
(32, 23);

/*
 Write a join query to query join table crew, position and crewPosition to select the 
following: 
a.  Columns firstName, lastName, phone from table crew 
b.  Column description from table position 
c.  Order by columns description and lastName 
d.  AS is implied and isn't always needed unless for columns
e.  The primary keys in all the tables is crewId and positionId
*/

SELECT c.firstName, c.lastName, c.phone, p.description
   FROM crew AS c, position AS p, crewPosition AS cp
 WHERE cp.crewId = c.id
   AND   cp.positionId = p.id
 ORDER BY p.description, c.lastName;

/* End of Assignment 5 Roshini Rajimon */

/* Assignment 4 Roshini Rajimon */

CREATE TABLE crewPosition (
    crewId int NOT NULL UNIQUE,
    positionId int NOT NULL,
    PRIMARY KEY(crewId, positionId)
);

ALTER TABLE crewPosition
    ADD FOREIGN KEY (crewId) REFERENCES crew (id);
    
ALTER TABLE crewPosition
    ADD FOREIGN KEY (positionId) REFERENCES position (id);

INSERT INTO crewPosition 
VALUES 
(5,1),
(9,2),
(4,3),
(8,5),
(3,6),
(7,10),
(2,12),
(10,16),
(6,20),
(1,24);

CREATE TABLE excursion (
    ID int NOT NULL AUTO_INCREMENT,
    name varchar(50) NOT NULL UNIQUE,
    description varchar(300) NOT NULL,
    size varchar(25) NOT NULL,
    type varchar(25) NOT NULL,
    foodBeverage varchar(25) NOT NULL,
    activityLevel varchar(25) NOT NULL,
    durationMinutes int NOT NULL,
    price DECIMAL(6, 2) NOT NULL,
    PRIMARY KEY(ID)
);

INSERT INTO excursion (name, description, size, type, foodBeverage, activityLevel, durationMinutes, price)
VALUES ('Skagway City and White Pass Summit', 'Start with a tour of historic Skagway, and learn of its lawless days during the Klondike Gold Rush of 1897-99 and travel through the White Pass Summit with lots of stops along the way to photograph the beautiful scenery.', 'Standard', 'Scenic', 'Not Included', 'Moderate', '150', '65.00');

INSERT INTO excursion (name, description, size, type, foodBeverage, activityLevel, durationMinutes, price)
VALUES('Scenic Waterfall Adventure', 'When you stop in Skagway, there is no better scenic and relaxing ride to the areas beautiful waterfall destinations, both in the state and along the Klondike Highway into Canada.', 'Standard', 'Cultural, Scenic', 'Not Included', 'Easy', '180', '75.00');

INSERT INTO excursion (name, description, size, type, foodBeverage, activityLevel, durationMinutes, price)
VALUES('Helicopter Glacier Discovery', 'When you stop in Skagway, there is no better scenic and relaxing ride to the areas beautiful waterfall destinations, both in the state and along the Klondike Highway into Canada.', 'Standard', 'Cultural, Scenic', 'Not Included', 'Easy', '180', '435.00');

INSERT INTO excursion (name, description, size, type, foodBeverage, activityLevel, durationMinutes, price)
VALUES('White Pass Summit Rail and Bus Excursion', 'See more of Alaska on this scenic excursion that combines the best of the White Pass Railroad with a bus tour along a different route with stops along the way.', 'Small', 'Scenic', 'Not Included', 'Easy', '225', '186.00');

INSERT INTO excursion (name, description, size, type, foodBeverage, activityLevel, durationMinutes, price)
VALUES('White Pass Summit Rail and Yukon Suspension Bridge', 'See more of Alaska on this scenic excursion that combines the best of the White Pass Railroad with an expedition to the Yukon Suspension Bridge.', 'Small', 'Scenic', 'Not Included', 'Easy', '285', '229.00');

/* End of Assignment 4 Roshini Rajimon */

/* Assignment 3 Roshini Rajimon */
ALTER TABLE crew
RENAME COLUMN lastName TO temp;

ALTER TABLE crew
RENAME COLUMN firstName TO lastName;

ALTER TABLE crew
RENAME COLUMN temp TO firstName;

CREATE TABLE cityState (
    city varchar(90) NOT NULL,
    state char(2) NOT NULL,
    zipCode char(5) NOT NULL UNIQUE,
    PRIMARY KEY(zipCode)
);

/* Last page of insert query presentation is where you insert by populating one table using another table (should have 17 rows)*/

insert into cityState (city, state, zipCode)
select distinct city, state, zipCode from crew;

insert into cityState (city, state, zipCode)
select distinct city, state, zipCode from passenger;

/* Alter table crew so that column zipCode is a foreign key to table cityState, column zipCode*/

ALTER TABLE crew
    ADD FOREIGN KEY (zipCode) REFERENCES cityState (zipCode);
    
/* Alter table crew to drop column city and state*/

ALTER TABLE crew DROP COLUMN city;
ALTER TABLE crew DROP COLUMN state;

/* Alter table passenger so that column zipCode is a foreign key to table cityState, column zipCode*/

ALTER TABLE passenger
    ADD FOREIGN KEY (zipCode) REFERENCES cityState (zipCode);
    
/* Alter table passenger to drop column city and state*/

ALTER TABLE passenger DROP COLUMN city;
ALTER TABLE passenger DROP COLUMN state;

/* End of Assignment 3 */

/* Assignment 2 Roshini Rajimon */
/*Create database cruise*/
CREATE DATABASE cruise;

/*Change database to use cruise
The SQL USE statement is used to select any existing database in the SQL schema*/
USE cruise;

/* Create 3 tables for crew, passenger, and position*/
/* Column names are comma seperated and it is easier to read in their own rows
RULE: Auto increment must have _ in the middle of it*/
CREATE TABLE crew (
    ID int NOT NULL AUTO_INCREMENT,
    lastName varchar(50) NOT NULL,
    firstName varchar(50) NOT NULL,
    address varchar(90) NOT NULL,
    city varchar(50) NOT NULL,
    state char(2) NOT NULL,
    zipCode char(5) NOT NULL,
    phone char(10) NOT NULL UNIQUE,
    email varchar(90) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

CREATE TABLE passenger (
    ID int NOT NULL AUTO_INCREMENT,
    lastName varchar(50) NOT NULL,
    firstName varchar(50) NOT NULL,
    address varchar(90) NOT NULL,
    city varchar(50) NOT NULL,
    state char(2) NOT NULL,
    zipCode char(5) NOT NULL,
    phone char(10) NOT NULL UNIQUE,
    email varchar(90) NOT NULL UNIQUE,
    PRIMARY KEY(ID)
);

/* Decimal will have 5 numbers in total and 2 numbers to the right of it for how much employees will get paid */
CREATE TABLE position (
    ID int NOT NULL AUTO_INCREMENT,
    description varchar(50) NOT NULL UNIQUE,
    hourly DECIMAL(5, 2) NOT NULL DEFAULT 11.00,
    PRIMARY KEY(ID)
);

/* There are two different ways we insert data into tables either into all the columns or some of the columns in this case we are only inserting into some of the columns bc one column in our data is auto incremented and it's autogenerated until we are finished inserting our statements */

INSERT INTO crew (lastName, firstName, address, city, state, zipCode, phone, email) VALUES
('Igor', 'Prince', '12 Creekside St', 'Huntington Beach', 'CA', '92647', '2025550109', 'iprince@cruise.com'),
('Dante', 'Rennie', '137 Wall St', 'Memphis', 'TN', '38117', '2025550112', 'drennie@cruise.com'),
('Thomas', 'Waters', '411 Shirley St', 'Abingdon', 'VA', '24210', '2025550115', 'twaters@cruise.com'),
('Avaya', 'Clarke', '7771 Border Court', 'San Marcos', 'CA', '92078', '2025550119', 'aclarke@cruise.com'),
('Haniya', 'Kaiser', '6 South Sulphur Springs Street', 'Jefferson', 'LA', '70121', '2025550121', 'hkaiser@cruise.com'),
('Victor', 'Newman', '942 New Saddle Drive', 'Covington', 'LA', '70433', '2025550122', 'vnewman@cruise.com'),
('Douglas', 'Guthrie', '9 Wrangler Ave', 'Ontario', 'CA', '91764', '2025550124', 'dguthrie@cruise.com'),
('Brian', 'Roberts', '7319 S. Greenview Drive', 'Cuyahoga Falls', 'OH', '44223', '2025550125', 'broberts@cruise.com'),
('Paris', 'Solis', '763 West Mulberry St', 'Battle Creek', 'MI', '49016', '2025550132', 'psolis@cruise.com'),
('Umaiza', 'Heath', '545 Ohio Ave', 'Scottsdale', 'AZ', '85260', '2025550135', 'uheath@cruise.com');

INSERT INTO passenger (lastName, firstName, address, city, state, zipCode, phone, email) VALUES
('Goodman', 'Yvonne', '12 Creekside St', 'Nashville', 'TN', '37205', '2025550109', 'ygoodman@isp.com'),
('Mackenzie', 'Dante', '137 Wall St', 'Nashville', 'TN', '37205', '2025550112', 'dmackenzie@isp.com'),
('Rollins', 'Alysha', '411 Shirley St', 'Nashville', 'TN', '37205', '2025550115', 'arollins@isp.com'),
('Gonzalez', 'Avaya', '7771 Border Court', 'Nashville', 'TN', '37205', '2025550119', 'agonzalez@isp.com'),
('Kelly', 'Haniya', '6 South Sulphur Springs Street', 'Nashville', 'TN', '37205', '2025550121', 'hkelly@isp.com'),
('Chambers', 'Nathalie', '942 New Saddle Drive', 'Clover', 'SC', '29710', '2025550122', 'nchambers@isp.com'),
('Rollins', 'Daniel', '9 Wrangler Ave', 'Clover', 'SC', '29710', '2025550124', 'drollins@isp.com'),
('Mckee', 'Beverley', '7319 S. Greenview Drive', 'Clover', 'SC', '29710', '2025550125', 'bmckee@isp.com'),
('Lindsey', 'Paris', '763 West Mulberry St', 'Clover', 'SC', '29710', '2025550132', 'plindsey@isp.com'),
('Melia', 'Umaiza', '545 Ohio Ave', 'Clover', 'SC', '29710', '2025550135', 'umelia@isp.com'),
('Prince', 'Nico', '20 Middle River Street', 'Willoughby', 'OH', '44094', '2025550137', 'nprince@isp.com'),
('Rennie', 'Javan', '8112 North Country St', 'Willoughby', 'OH', '44094', '2025550139', 'jrennie@isp.com'),
('Waters', 'Ali', '83 Rockland Lane', 'Willoughby', 'OH', '44094', '2025550144', 'awaters@isp.com'),
('Clarke', 'JohnPaul', '1 Riverside Lane', 'Willoughby', 'OH', '44094', '2025550153', 'jpcClarke@isp.com'),
('Kaiser', 'Dane', '694 Wall Road', 'Willoughby', 'OH', '44094', '2025550155', 'kdaiser@isp.com'),
('Newman', 'Hammad', '9970 State Court', 'Duluth', 'GA', '30096', '2025550157', 'hnewman@isp.com'),
('Guthrie', 'Maha', '54 Woodsman Drive', 'Duluth', 'GA', '30096', '2025550161', 'mguthrie@isp.com'),
('Roberts', 'Tulisa', '7174 Studebaker Street', 'Duluth', 'GA', '30096', '2025550163', 'troberts@isp.com'),
('Solis', 'Robin', '8474 Wentworth Street', 'Duluth', 'GA', '30096', '2025550164', 'rsolis@isp.com'),
('Heath', 'Kavita', '796 Hartford St', 'Duluth', 'GA', '30096', '2025550165', 'kheath@isp.com'),
('White', 'Meera', '484 Bridge St', 'Piscataway', 'NJ', '08854', '2025550166', 'mwhite@isp.com'),
('Esparza', 'Bradlee', '7031 Gainsway St', 'Piscataway', 'NJ', '08854', '2025550173', 'besparza@isp.com'),
('Leonard', 'Leilani', '37 Monroe Street', 'Piscataway', 'NJ', '08854', '2025550175', 'lleonard@isp.com'),
('Brook', 'Stefanie', '7990 West Surrey St', 'Piscataway', 'NJ', '08854', '2025550179', 'sbrook@isp.com'),
('Squires', 'Grover', '7618 Madison Court', 'Piscataway', 'NJ', '08854', '2025550180', 'gsquires@isp.com'),
('Kumar', 'Jonathan', '25 Annadale Court', 'Jupiter', 'FL', '33458', '2025550182', 'jkumar@isp.com'),
('Neville', 'Angus', '9841 Smith Drive', 'Jupiter', 'FL', '33458', '2025550187', 'aneville@isp.com'),
('Sparrow', 'Uzair', '7999 Hall Street', 'Jupiter', 'FL', '33458', '2025550188', 'usparrow@isp.com'),
('Currie', 'Amari', '8411 Pleasant St', 'Jupiter', 'FL', '33458', '2025550194', 'acurrie@isp.com'),
('Wallace', 'Imaani', '33 Pierce Rd', 'Jupiter', 'FL', '33458', '2025550195', 'iwallace@isp.com'),
('House', 'Efe', '97 High Point Street', 'Glenarden', 'MD', '20706', '2025550196', 'ehouse@isp.com'),
('Atkinson', 'Atticus', '66 Harrison Dr', 'Glenarden', 'MD', '20706', '2025550197', 'aatkinson@isp.com'),
('Ramirez', 'Michelle', '370 Hill Field Ave', 'Glenarden', 'MD', '20706', '2025550198', 'mramirez@isp.com'),
('Hassan', 'Remy', '249 Devon Lane', 'Glenarden', 'MD', '20706', '2025550199', 'rhassan@isp.com'),
('Beck', 'Jordana', '7911 Carson Lane', 'Glenarden', 'MD', '20706', '2025550200', 'jbeck@isp.com');

INSERT INTO position (description, hourly) VALUES
('Accounting & Finance', 15.00),
('Activities & Fitness', 15.00),
('Administration', 18.00),
('Advertising & Marketing', 21.00),
('Casino', 13.00),
('Culinary Chef', 25.00),
('Deck & Engine', 18.00),
('Engineering', 39.00),
('Entertainment', 22.00),
('Food & Beverage', 13.00),
('Front Desk & Concierge', 21.00),
('Guest Services', 14.00),
('Housekeeping', 12.00),
('HR', 15.00),
('IT & Internet', 20.00),
('Legal', 40.00),
('Mechanic & Maintenance', 34.00),
('Procurement & Purchasing', 18.00),
('Retail & Merchandising', 24.00),
('Sales & Reservations', 24.00),
('Salon & Spa', 25.00),
('Security & Surveillance', 18.00),
('Shore Excursion', 20.00),
('Travel & Tourism', 23.00);
/* End of Assignment 2 */