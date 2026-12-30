-- Query 1: INNER JOIN
SELECT t.ticket_number, tc.category_name
FROM ticket t
INNER JOIN ticket_category tc
ON t.category_id = tc.category_id
ORDER BY t.ticket_number
-- Query 2: INNER JOIN (Three tables)
SELECT t.ticket_number, u.email AS agent_email,
       ta.responsibility
FROM ticket t
INNER JOIN ticket_assignment ta
ON t.ticket_id = ta.ticket_id
INNER JOIN [user] u
ON ta.agent_id = u.user_id
ORDER BY t.ticket_number;
-- Query 3: LEFT JOIN
SELECT tc.category_name, t.ticket_number
FROM ticket_category tc
LEFT JOIN ticket t
ON tc.category_id = t.category_id
ORDER BY tc.category_name, t.ticket_number;
-- Query 4: LEFT JOIN + IS NULL
SELECT tc.category_name
FROM ticket_category tc
LEFT JOIN ticket t
ON tc.category_id = t.category_id
WHERE t.ticket_id IS NULL
ORDER BY tc.category_name;
-- Query 5: RIGHT JOIN
SELECT tg.tag_name, tt.ticket_id
FROM ticket_tag tt
RIGHT JOIN tag tg
ON tt.tag_id = tg.tag_id
ORDER BY tg.tag_name, tt.ticket_id;
-- Query 6: FULL OUTER JOIN
SELECT tc.category_name, t.ticket_number
FROM ticket_category tc
FULL OUTER JOIN ticket t
ON tc.category_id = t.category_id
ORDER BY tc.category_name, t.ticket_number;
-- Query 7: CROSS JOIN
SELECT tg.tag_name, r.role_name
FROM tag tg
CROSS JOIN role r
ORDER BY tg.tag_name, r.role_name;
-- Query 8: SELF JOIN
SELECT c.category_name AS child_category,
       p.category_name AS parent_category
FROM ticket_category c
INNER JOIN ticket_category p
ON c.parent_category_id = p.category_id
ORDER BY c.category_name;
-- Query 9: Many-to-Many JOIN
SELECT t.ticket_number, tg.tag_name
FROM ticket_tag tt
INNER JOIN ticket t
ON tt.ticket_id = t.ticket_id
INNER JOIN tag tg
ON tt.tag_id = tg.tag_id
ORDER BY t.ticket_number, tg.tag_name;
-- Query 10: Multi-table JOIN
SELECT t.ticket_number,
       u.email AS customer_email,
       cp.company_name,
       tc.category_name
FROM ticket t
INNER JOIN [user] u
ON t.requester_id = u.user_id
INNER JOIN customer_profile cp
ON u.user_id = cp.user_id
INNER JOIN ticket_category tc
ON t.category_id = tc.category_id
ORDER BY t.ticket_number;
-- Query 11: INNER JOIN + LEFT JOIN
SELECT tm.message_id,
       t.ticket_number,
       u.email AS author_email,
       ta.file_name
FROM ticket_message tm
INNER JOIN ticket t
ON tm.ticket_id = t.ticket_id
INNER JOIN [user] u
ON tm.author_id = u.user_id
LEFT JOIN ticket_attachment ta
ON tm.message_id = ta.message_id
ORDER BY tm.message_id;
-- Query 12: LEFT JOIN with ON condition
SELECT t.ticket_number,
       tm.message_id,
       tm.is_internal
FROM ticket t
LEFT JOIN ticket_message tm
ON t.ticket_id = tm.ticket_id
AND tm.is_internal = 0
ORDER BY t.ticket_number, tm.message_id;