--query1 inner join
select t.ticket_number,tm.team_name
from ticket t inner join team tm 
on t.team_id = tm.team_id
order by t.ticket_number;
--query2 3 join tables
select t.ticket_number,tm.team_name,d.department_name
from ticket t inner join team tm on t.team_id = tm.team_id
inner join department d on tm.department_id = d.department_id
order by t.ticket_number;
--query 3 left join
select tm.team_name,t.ticket_number 
from team tm
left join ticket t
on tm.team_id = t.team_id
order by tm.team_name,t.ticket_number;
select * from team;
--query4 
select tm.team_name 
from team tm 
left join ticket t 
on tm.team_id = t.team_id
where t.ticket_id is null
order by tm.team_name;
--query5 
select u.email,ta.ticket_id from ticket_assignment ta
right join [user] u
on ta.technician_id = u.user_id 
order by u.email,ta.ticket_id;
--query6
SELECT tm.team_name, t.ticket_number
FROM team tm
FULL OUTER JOIN ticket t
ON tm.team_id = t.team_id
ORDER BY tm.team_name, t.ticket_number;
-- Query 7: CROSS JOIN
SELECT tm.team_name, r.role_name
FROM team tm
CROSS JOIN role r
ORDER BY tm.team_name, r.role_name;
-- Query 8: SELF JOIN
SELECT u1.email AS user1_email,
       u2.email AS user2_email,
       u1.role_id
FROM [user] u1
INNER JOIN [user] u2
ON u1.role_id = u2.role_id
AND u1.user_id < u2.user_id
ORDER BY u1.user_id, u2.user_id;
-- Query 9: Many-to-Many JOIN
SELECT tm.team_name,
       u.email AS member_email,
       m.team_role
FROM team_member m
INNER JOIN team tm
ON m.team_id = tm.team_id
INNER JOIN [user] u
ON m.user_id = u.user_id
ORDER BY tm.team_name, u.email;
-- Query 10: Four-table JOIN
SELECT t.ticket_number,
       tm.team_name,
       u.email AS technician_email,
       ta.responsibility AS assignment_role
FROM ticket t
INNER JOIN team tm
ON t.team_id = tm.team_id
INNER JOIN ticket_assignment ta
ON t.ticket_id = ta.ticket_id
INNER JOIN [user] u
ON ta.technician_id = u.user_id
ORDER BY t.ticket_number, u.email;
SELECT * FROM ticket_assignment;
--my database uses responsibility instead of assignment_role.
-- Query 11: Multiple LEFT JOINs
SELECT t.ticket_number,
       a.asset_tag,
       s.breached
FROM ticket t
LEFT JOIN asset a
ON t.asset_id = a.asset_id
LEFT JOIN ticket_sla s
ON t.ticket_id = s.ticket_id
ORDER BY t.ticket_number;
SELECT * FROM ticket_comment;
-- Query 12: LEFT JOIN with ON Filtering
SELECT t.ticket_number,
       c.content AS internal_comment,
       u.email AS author_email
FROM ticket t
LEFT JOIN ticket_comment c
ON t.ticket_id = c.ticket_id
AND c.is_internal = 1
LEFT JOIN [user] u
ON c.user_id = u.user_id
ORDER BY t.ticket_number, c.comment_id;


