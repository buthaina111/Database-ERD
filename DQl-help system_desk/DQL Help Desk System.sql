use HelpDeskDB;
Go
--task1:
select*from ticket;
--task2:
select ticket_number AS ticket_no
from ticket
order by ticket_number ASC;
--task3
select*
from ticket 
where status = 'open';
--task4
select*from ticket 
where status = 'open'
and (priority = 'high' or priority = 'critical');
--task5
select*from ticket where asset_id is null;
--task6
select*from ticket where ticket_number like 'INC%';
--task7
select*from asset where asset_tag like '%02';
--task8
select*from[user]where first_name like '%a%';
--task9
select*from asset where status = 'active'
and assigned_to is null;
SELECT asset_tag, status, assigned_to
FROM asset;
--adapted query based on existing asset status
select * from asset where status = 'Available' 
and assigned_to is null;
SELECT *
FROM asset
WHERE LTRIM(RTRIM(status)) = 'Available'
AND assigned_to IS NULL;

SELECT * FROM ticket_sla;
-- Task 10

SELECT sla_id, target_response_min,
       target_resolution_min
FROM ticket_sla
WHERE breached = 1;
--task11
select top 2 * from ticket order by ticket_id DESC;
--task12
select TOP 1 * from ticket_sla
where target_response_min is not null
order by target_response_min ASC, sla_id ASC;



