-- Query 1: Count all tickets
--COUNT(*) counts all rows, including rows with NULL values.
SELECT COUNT(*) AS ticket_count
FROM ticket;
-- Query 2: Count open tickets
--WHERE filters rows before COUNT calculates the total.
SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open';
-- Query 3: Count distinct requesters
--COUNT(DISTINCT) counts unique, non-NULL values.
SELECT COUNT(DISTINCT requester_id) AS requester_count
FROM ticket;
-- Query 4: Count tickets per category
--GROUP BY groups tickets by category,
-- and ORDER BY sorts the results.
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count ASC, category_id ASC;
-- Query 5: Minimum and maximum tag ID
-- MIN and MAX return the lowest and highest
-- values and ignore NULL values.
SELECT MIN(tag_id) AS min_tag_id,
       MAX(tag_id) AS max_tag_id
FROM ticket_tag;
-- Query 6: Tickets with more than one tag
--HAVING filters groups based on their tag count.
SELECT ticket_id, COUNT(*) AS tag_count
FROM ticket_tag
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;
-- Query 7: Count open tickets per category
-- WHERE filters rows before GROUP BY.
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open'
GROUP BY category_id
ORDER BY category_id;
-- Query 8: Categories with more than one ticket
-- HAVING filters groups based on their ticket count.
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
HAVING COUNT(*) > 1
ORDER BY category_id;
-- Query 9: Order categories by ticket count
--SELECT aliases can be used in ORDER BY.
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id ASC;
-- Query 10A: LEFT JOIN with WHERE
--WHERE filters rows after the JOIN.
SELECT c.category_id, t.ticket_number, t.status
FROM ticket_category c
LEFT JOIN ticket t
ON c.category_id = t.category_id
WHERE t.status = 'Open'
ORDER BY c.category_id, t.ticket_number;
-- Query 10B: LEFT JOIN with ON
--ON filters matching tickets while preserving all categories.
SELECT c.category_id, t.ticket_number, t.status
FROM ticket_category c
LEFT JOIN ticket t
ON c.category_id = t.category_id
AND t.status = 'Open'
ORDER BY c.category_id, t.ticket_number;
-- Query 11: Top two categories by ticket count
-- TOP limits the ordered result to two rows.
-- category_id breaks ties between equal ticket counts.
SELECT TOP (2) category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id ASC;
-- Query 12: Correct aggregate filtering
-- WHERE is processed before SELECT, so the alias is unavailable.
-- HAVING filters groups after GROUP BY.
SELECT c.category_id, COUNT(*) AS ticket_count
FROM ticket_category c
JOIN ticket t ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1
ORDER BY c.category_id;