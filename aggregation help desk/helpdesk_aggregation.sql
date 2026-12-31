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
--COUNT(DISTINCT) counts unique, non-NULL requesters.
SELECT COUNT(DISTINCT requester_id) AS requester_count
FROM ticket;
-- Query 4: Count tickets per team
-- GROUP BY groups tickets by team,
-- and ORDER BY sorts the results.
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count ASC, team_id ASC;
-- Query 5: Minimum and maximum SLA response time
-- Note: MIN and MAX return the lowest and highest
-- response times and ignore NULL values.
SELECT MIN(target_response_min) AS min_response,
       MAX(target_response_min) AS max_response
FROM ticket_sla;
-- Query 6: Tickets with more than one technician assignment
--HAVING filters groups based on their assignment count.
SELECT ticket_id, COUNT(*) AS assignment_count
FROM ticket_assignment
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;
-- Query 7: Count high and critical priority tickets per team
--WHERE filters rows before GROUP BY.
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
WHERE priority IN ('High', 'Critical')
GROUP BY team_id
ORDER BY team_id;
-- Query 8: Teams with more than one ticket
--HAVING filters groups based on their ticket count.
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
HAVING COUNT(*) > 1
ORDER BY team_id;
-- Query 9: Order teams by ticket count
--SELECT aliases can be used in ORDER BY.
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;
-- Query 10A: LEFT JOIN with WHERE
--WHERE filters rows after the JOIN.
SELECT tm.team_id, t.ticket_number, t.status
FROM team tm
LEFT JOIN ticket t
ON tm.team_id = t.team_id
WHERE t.status = 'Open'
ORDER BY tm.team_id, t.ticket_number;
-- Query 10B: LEFT JOIN with ON
-- ON filters matching tickets while preserving all teams.
SELECT tm.team_id, t.ticket_number, t.status
FROM team tm
LEFT JOIN ticket t
ON tm.team_id = t.team_id
AND t.status = 'Open'
ORDER BY tm.team_id, t.ticket_number;
-- Both queries return the same result because
-- all teams currently have at least one open ticket.
-- ON preserves unmatched teams, while WHERE removes them.
-- Query 11: Top two teams by ticket count
--TOP limits the ordered result to two rows.
-- team_id breaks ties between equal ticket counts.
SELECT TOP (2) team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id ASC;
-- Query 12: Correct aggregate filtering
--HAVING filters groups after GROUP BY.
-- SELECT aliases cannot be used in WHERE or HAVING.
SELECT t.team_id, COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
HAVING COUNT(*) > 1
ORDER BY t.team_id;
--Notes
-- The queries were executed using my existing
-- database. Some results differ from the sample data
-- because the database contains different records.

