USE SupportTicketDB;
GO
-- Task 1: Return all columns of every ticket
SELECT *
FROM ticket;
-- Task 2: Return company names sorted alphabetically
SELECT company_name AS company_name
FROM customer_profile
ORDER BY company_name ASC;
-- Task 3: Return tickets whose status is Open
SELECT *
FROM ticket
WHERE status = 'Open';
-- Task 4: Return tickets from Email or Chat channels
SELECT *
FROM ticket
WHERE channel = 'Email' OR channel = 'Chat';
-- Task 5: Return top-level categories
SELECT *
FROM ticket_category
WHERE parent_category_id IS NULL;
-- Task 6: Return messages of T-100, oldest first
-- Actual ticket_id is 9 in my database
SELECT *
FROM ticket_message
WHERE ticket_id = 9
ORDER BY created_at ASC;
-- Task 7: Return internal messages only
SELECT *
FROM ticket_message
WHERE is_internal = 1;
-- Task 8: Return categories whose name starts with L
SELECT *
FROM ticket_category
WHERE category_name LIKE 'L%';
-- Task 9: Return companies whose name contains the letter e
SELECT *
FROM customer_profile
WHERE company_name LIKE '%e%';
-- Task 10: Return attachments whose file name ends with .png
SELECT *
FROM ticket_attachment
WHERE file_name LIKE '%.png';
-- Task 11: Return TOP 2 tickets by ticket number, highest first
SELECT TOP 2 *
FROM ticket
ORDER BY ticket_number DESC;
-- Task 12: Return TOP 3 users sorted alphabetically
SELECT TOP 3 user_id, first_name, last_name
FROM [user]
ORDER BY first_name ASC, last_name ASC;

