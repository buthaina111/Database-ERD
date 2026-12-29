SELECT DB_NAME();
SELECT DB_NAME() AS CurrentDatabase;
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
SELECT * FROM role;
SELECT * FROM department;
SELECT * FROM [user];
SELECT * FROM team;
-- Insert sample roles
INSERT INTO role (role_name)
VALUES
('Admin'),
('Manager'),
('Technician'),
('Requester');
--INSERT SAMPLE DEPARTMENT--
INSERT INTO department(department_name)
VALUES
('It'),
('Finance'),
('HR');
-- Insert sample users
INSERT INTO [user]
(role_id, department_id, first_name, last_name, email, password_hash)
VALUES
(2, 1, 'Ana', 'Ali', 'ana@example.com', 'demo_hash1'),
(3, 1, 'Ben', 'Ahmed', 'ben@example.com', 'demo_hash2'),
(4, 2, 'Cara', 'Salim', 'cara@example.com', 'demo_hash3');
SELECT user_id, first_name, role_id, department_id, email
FROM [user];
-- Insert sample teams
SET IDENTITY_INSERT team ON;

INSERT INTO team (team_id, department_id, team_name)
VALUES
(10, 1, 'Network'),
(11, 1, 'Applications');

SET IDENTITY_INSERT team OFF;
SELECT * FROM team_member;
-- Insert sample team members
INSERT INTO team_member (team_id, user_id, team_role)
VALUES
(10, 2, 'Lead'),
(11, 1, 'Member');
SELECT * FROM team_member;
SELECT * FROM asset;
--INSERT SAMPLE ASSETS--
SET IDENTITY_INSERT asset ON;
INSERT INTO asset 
(asset_id, asset_tag,asset_type,serial_number,status,assigned_to)
VALUES
(200, 'LAP-01', 'Laptop','SN001','Active',3),
(201,'MON-02','Monitor','SN002','Active',null);
SET IDENTITY_INSERT asset OFF;
SELECT name, definition
FROM sys.check_constraints
WHERE name = 'ck_asset_status';
EXEC sp_helpconstraint 'dbo.asset';
SELECT definition
FROM sys.check_constraints
WHERE name = 'ck_asset_status';
-- Insert sample assets
SET IDENTITY_INSERT asset ON;

INSERT INTO asset
(asset_id, asset_tag, asset_type, serial_number, status, assigned_to)
VALUES
(200, 'LAP-01', 'Laptop', 'SN001', 'Assigned', 3),
(201, 'MON-02', 'Monitor', 'SN002', 'Available', NULL);

SET IDENTITY_INSERT asset OFF;
SELECT * FROM asset;
-- Active is not permitted by ck_asset_status.
-- Assigned and Available are used to respect
-- the existing CHECK constraint.
SELECT * FROM ticket;

SELECT name, definition
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.ticket');
-- Insert sample tickets
SET IDENTITY_INSERT ticket ON;

INSERT INTO ticket
(ticket_id, ticket_number, requester_id, team_id,
asset_id, title, description, category, priority,
status, closed_at)
VALUES
(300, 'INC-100', 3, 10, 200,
'Laptop issue', 'Laptop is not working',
'Hardware', 'High', 'Open', NULL),

(301, 'REQ-101', 1, 11, NULL,
'Software request', 'Software installation',
'Software', 'Low', 'Closed', CURRENT_TIMESTAMP);

SET IDENTITY_INSERT ticket OFF;
SELECT * FROM ticket;
SELECT * FROM ticket_sla;
-- Insert sample ticket SLA records
SET IDENTITY_INSERT ticket_sla ON;

INSERT INTO ticket_sla
(sla_id, ticket_id, target_response_min,
target_resolution_min, breached)
VALUES
(400, 300, 60, 480, 0),
(401, 301, 60, 480, 0);

SET IDENTITY_INSERT ticket_sla OFF;
SET IDENTITY_INSERT ticket OFF;
SELECT * FROM ticket_sla;
SET IDENTITY_INSERT ticket OFF;

SET IDENTITY_INSERT ticket_sla ON;

INSERT INTO ticket_sla
(sla_id, ticket_id, target_response_min,
target_resolution_min, breached)
VALUES
(400, 300, 60, 480, 0),
(401, 301, 60, 480, 0);

SET IDENTITY_INSERT ticket_sla OFF;

SELECT * FROM ticket_sla;
SELECT * FROM ticket_assignment;
-- Insert sample ticket assignments
INSERT INTO ticket_assignment
(ticket_id, technician_id, assigned_by, responsibility)
VALUES
(300, 2, 1, 'Owner'),
(301, 2, 1, 'Helper');
SELECT * FROM ticket_assignment;
SELECT * FROM ticket_comment;
-- Insert sample ticket comments
INSERT INTO ticket_comment
(ticket_id, user_id, content, is_internal)
VALUES
(300, 2, 'Checking the laptop issue', 1),
(300, 3, 'Thank you for your support', 0);
SELECT * FROM ticket_comment;
DELETE FROM ticket_comment
WHERE comment_id IN (3, 4);

-- Task 1: Insert new department, team,
-- technician and team member

-- Task 1.1: Insert new department
INSERT INTO department (department_name)
VALUES ('Security');

SELECT * FROM department;
--insert new team
INSERT INTO team (department_id, team_name)
VALUES(5, 'Security support');
SELECT * FROM team;
--insert new technician
insert into [user]
(role_id,department_id, first_name, last_name, email, password_hash)
values 
(3,5,'Sara','Ali','sara@example.com','demo_hash4');
select user_id,role_id,department_id, first_name,email from[user];
--insert new team member 
insert into team_member(team_id,user_id,team_role)
values(12,5,'member');
SELECT * FROM team_member;
--insert new asset
insert into asset(asset_tag,asset_type,serial_number,status,assigned_to)
values
('LAP-03','laptop','SN003','Assigned',3);
SELECT*FROM asset;
--insert a new ticket
INSERT INTO ticket 
(ticket_number,requester_id,team_id,asset_id,
title,description,category,priority,status)
VALUES
('INC-102',3,12,202,'LAPTOP CONNECTION ISSUE','laptop cannot connect to network',
'hardware','high','open');
select *from ticket;
--insert sla from new ticket
INSERT INTO ticket_sla(ticket_id,target_response_min,target_resolution_min,breached)
values
(302,60,480,0);
select*from ticket_sla;
--verify asset, ticket and sla
select 
t.ticket_id,t.ticket_number,a.asset_id,a.asset_tag,t.status,
s.target_response_min,s.target_resolution_min
from ticket t 
join asset a ON t.asset_id = a.asset_id
join ticket_sla s ON t.ticket_id = s.ticket_id 
where t.ticket_id = 302;
update ticket_sla 
set target_response_min = 60
where ticket_id = 302;
--insert ticket without asset 
insert into ticket 
(ticket_number, requester_id, team_id, asset_id, 
title, description,category,priority,status)
values
('REQ-103',3,11,NULL,
'password reset','user forget password','software','low','open');
select*from ticket;
select ticket_id,ticket_number,asset_id 
from ticket 
where ticket_number = 'REQ-103';
---insert sla
insert into ticket_sla 
(ticket_id,target_response_min,target_resolution_min,breached)
values(
(select ticket_id from ticket where ticket_number = 'REQ-103'),
60,480,0
);
select*from ticket_sla;
--verify ticket without asset and sla
select
t.ticket_id,t.ticket_number,t.asset_id,t.status,s.target_response_min,
s.target_resolution_min
from ticket t 
join ticket_sla s ON t.ticket_id = s.ticket_id 
where t.ticket_number = 'REQ-103';
--insert two ticket assignments
insert into ticket_assignment
(ticket_id, technician_id, assigned_by, responsibility)
values
(302,2,1,'owner'),
(302,5,1,'helper');
--verify ticket assignment
select
t.ticket_number,
u.first_name AS technician_name,
ta.responsibility,ta.status 
from ticket_assignment ta
JOIN ticket t ON ta.ticket_id = t.ticket_id
join [user] u ON ta.technician_id = u.user_id 
where ta.ticket_id = 302;
--insert internal and public comment
insert into ticket_comment
(ticket_id,user_id,content,is_internal)
values
(302 ,2,'checking the network connection',1),
(302,5,'we are working on your issue',0);
--verify internal and public comments
select
t.ticket_number,
u.first_name,
c.content,
c.is_internal
from ticket_comment c 
join ticket t ON c.ticket_id = t.ticket_id 
join [user] u ON c.user_id = u.user_id
where c.ticket_id = 302;
--open high_priority tickets
SELECT
t.ticket_id,t.ticket_number,t.title,u.first_name AS requseter_name,
tm.team_name,t.priority,t.status
from ticket t 
join [user] u ON t.requester_id = u.user_id
join team tm ON t.team_id = tm.team_id
where t.status = 'open'
AND t.priority = 'high'
order by t.ticket_id;
--count comments for each ticket 
select 
ticket_id,count(*)AS comment_count
from ticket_comment group by ticket_id order by ticket_id;
-- Task 8: Find assets without tickets
SELECT
    a.asset_id,
    a.asset_tag,
    a.asset_type,
    a.status
FROM asset a
LEFT JOIN ticket t ON a.asset_id = t.asset_id
WHERE t.ticket_id IS NULL;
-- Task 9: Technician workload report
SELECT
    u.user_id,
    u.first_name AS technician_name,
    COUNT(ta.ticket_id) AS ticket_count
FROM [user] u
JOIN role r ON u.role_id = r.role_id
LEFT JOIN ticket_assignment ta
ON u.user_id = ta.technician_id
WHERE r.role_name = 'Technician'
GROUP BY u.user_id, u.first_name
ORDER BY ticket_count DESC;
--update ticket status
update ticket
set status = 'in progress'
where ticket_id = 300;
-- Task 10.2: Update first response time
UPDATE ticket_sla
SET first_response_at = CURRENT_TIMESTAMP
WHERE ticket_id = 300;
-- Verify updated ticket and SLA
SELECT
    t.ticket_id,
    t.ticket_number,
    t.status,
    s.first_response_at
FROM ticket t
JOIN ticket_sla s ON t.ticket_id = s.ticket_id
WHERE t.ticket_id = 300;
-- Delete ticket and related records
DELETE FROM ticket_comment
WHERE ticket_id = 301;

DELETE FROM ticket_assignment
WHERE ticket_id = 301;

DELETE FROM ticket_sla
WHERE ticket_id = 301;

DELETE FROM ticket
WHERE ticket_id = 301;
SELECT * FROM ticket_comment WHERE ticket_id = 301;

SELECT * FROM ticket_assignment WHERE ticket_id = 301;

SELECT * FROM ticket_sla WHERE ticket_id = 301;

SELECT * FROM ticket WHERE ticket_id = 301;
-- Successful transaction
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO ticket
    (ticket_number, requester_id, team_id, asset_id,
    title, description, category, priority, status)
    VALUES
    ('INC-104', 3, 10, NULL,
    'Network issue', 'Cannot connect to network',
    'Hardware', 'High', 'Open');

    DECLARE @NewTicketID INT = SCOPE_IDENTITY();

    INSERT INTO ticket_sla
    (ticket_id, target_response_min,
    target_resolution_min, breached)
    VALUES
    (@NewTicketID, 60, 480, 0);

    INSERT INTO ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
    VALUES
    (@NewTicketID, 2, 1, 'Owner');

    COMMIT TRANSACTION;
    PRINT 'Transaction committed successfully';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    PRINT ERROR_MESSAGE();
END CATCH;
-- Task 12.2: Rollback duplicate assignment
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @RollbackTicketID INT;

    SELECT @RollbackTicketID = ticket_id
    FROM ticket
    WHERE ticket_number = 'INC-104';

    INSERT INTO ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
    VALUES
    (@RollbackTicketID, 5, 1, 'Helper');

    -- Intentionally insert duplicate assignment
    INSERT INTO ticket_assignment
    (ticket_id, technician_id, assigned_by, responsibility)
    VALUES
    (@RollbackTicketID, 5, 1, 'Helper');

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
    PRINT 'Transaction rolled back successfully';
END CATCH;
-- Task-- Verify COMMIT and ROLLBACK
SELECT
    t.ticket_id,
    t.ticket_number,
    s.target_response_min,
    s.target_resolution_min,
    ta.technician_id,
    ta.responsibility
FROM ticket t
JOIN ticket_sla s ON t.ticket_id = s.ticket_id
JOIN ticket_assignment ta ON t.ticket_id = ta.ticket_id
WHERE t.ticket_number = 'INC-104';











