/* create stored procedure */
USE cruise;

DELIMITER $$
DROP PROCEDURE IF EXISTS payCheck$$ 
CREATE PROCEDURE payCheck (IN crewNum int, INOUT salary varchar(4000))
BEGIN
 
 -- declare variables FIRST!
 DECLARE v_finished INTEGER DEFAULT 0;
 DECLARE v_lines varchar(100) DEFAULT "--------------------------------------------------------------------------------";
 DECLARE v_cFirst varchar(100) DEFAULT "";
 DECLARE v_cLast varchar(100) DEFAULT "";
 DECLARE v_cAddress varchar(100) DEFAULT "";
 DECLARE v_cCity varchar(100) DEFAULT "";
 DECLARE v_cState varchar(100) DEFAULT "";
 DECLARE v_cZip varchar(100) DEFAULT "";
 DECLARE v_tHours int DEFAULT 0;
 DECLARE v_pHourly decimal(5,2) DEFAULT 0.0;
 DECLARE v_overtime INT DEFAULT 0;
 DECLARE v_count integer DEFAULT 0;
 DECLARE v_pay decimal(8,2) DEFAULT 0.0;
 
 -- declare cursor for crew
 DEClARE crew_cursor CURSOR FOR 
 SELECT c.firstName,
        c.lastName,
        c.address,
        cs.city,
        cs.state,
        cs.zipCode,
        (t.sun + t.mon + t.tues + t.wed + t.thurs + t.fri + t.sat)
        AS hours,
        p.hourly
 FROM crew c, cityState cs, timesheet t, position p, crewposition cp
 WHERE c.zipCode = cs.zipCode
    AND t.crewId = c.id
    AND cp.crewId = c.id
    AND cp.positionId = p.id
    AND t.crewId = crewNum;

-- declare NOT FOUND handler
 DECLARE CONTINUE HANDLER 
        FOR NOT FOUND SET v_finished = 1;

-- open the cursor
OPEN crew_cursor;

 -- use a label for the LOOP
 get_crew: LOOP
 
 -- fetch the data into local variables
 FETCH crew_cursor INTO
    v_cFirst,
    v_cLast,
    v_cAddress,
    v_cCity,
    v_cState,
    v_cZip,
    v_tHours,
    v_pHourly;
    
 -- check if reached the end of the result set
 IF v_finished = 1 THEN 
    LEAVE get_crew;
 END IF;
 
-- increment the counter v_count by 1 (one)
SET v_count = v_count + 1;

-- build the salary check --
-- debug statements --
/*
SELECT v_cFirst;
SELECT v_cLast;
SELECT v_cAddress; 
SELECT v_cCity; 
SELECT v_cZip;
*/

-- formatting the crew salary check

IF v_count = 1 THEN
    -- calculate the salary
    IF v_tHours <= 40 THEN
       SET v_pay = v_tHours * v_pHourly;
    ELSEIF v_tHours > 40 THEN
        SET v_overtime = (v_tHours - 40) * (v_pHourly * 1.5);
        SET v_pay = 40 * v_pHourly;
        SET v_pay = v_pay + v_overtime;
    END IF;

-- debug statements --
-- SELECT v_pay;

-- from
    SET salary = CONCAT(salary, '\From:\n'); 
    SET salary = CONCAT(salary, '\nCGS 2545 Cruiselines\n'); 
    SET salary = CONCAT(salary, '\UCF\n'); 
    SET salary = CONCAT(salary, '\MSB 260\n\n'); 
    SET salary = CONCAT(salary, 'Pay to the order of:\n\n');
    SET salary = CONCAT(salary, v_cFirst, ' ', v_cLast, '\n');
    SET salary = CONCAT(salary, v_cAddress, '\n');
    SET salary = CONCAT(salary, v_cCity, ', ', v_cState, ' ', v_cZip,'\n\n');
    SET salary = CONCAT(salary, 'In the amount of:\n\n');
    SET salary = CONCAT(salary, '$', v_pay, '\n');
    SET salary = CONCAT(salary, '\n', v_lines, '\n');
    

/*

    write concatenated SET statements here

    -- payee

    -- amount

*/


END IF;

-- debug statements --
-- SELECT salary;
 
-- end the loop
END loop get_crew;

-- close the cursor
CLOSE crew_cursor;
 
 -- end the stored procedure
END$$
 
 -- reset the delimiter
DELIMITER ;

-- test the stored procedure

--  Ty Bell
set @salary = "";
CALL paycheck(36, @salary);
select @salary;

--  Oliwier Barnett
set @salary = "";
CALL paycheck(13, @salary);
select @salary;

--  Rebekah Morgan
set @salary = "";
CALL paycheck(24, @salary);
select @salary;

--  Krystal Walters
set @salary = "";
CALL paycheck(22, @salary);
select @salary;

--  Kaya Hodge
set @salary = "";
CALL paycheck(30, @salary);
select @salary;

--  Paris Solis
set @salary = "";
CALL paycheck(9, @salary);
select @salary;

-- Umaiza Heath
set @salary = "";
CALL paycheck(10, @salary);
select @salary;

-- Floyd Johns
set @salary = "";
CALL paycheck(37, @salary);
select @salary;

-- Jemima HeatMillerh
set @salary = "";
CALL paycheck(31, @salary);
select @salary;

-- Raja Glass
set @salary = "";
CALL paycheck(16, @salary);
select @salary;
