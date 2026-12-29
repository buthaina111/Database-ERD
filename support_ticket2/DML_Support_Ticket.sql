USE SupportTicketDB;
GO

SELECT name FROM sys.tables;

SELECT * FROM [role];

SELECT * FROM [user];
-- Sample Data: Roles

INSERT INTO [role] (role_name)
VALUES
('Admin'),
('Agent'),
('Customer');

SELECT * FROM [role];
-- Sample Data: Users

INSERT INTO [user]
(role_id, first_name, last_name, email,
password_hash, is_active)
VALUES
(2, 'Ana', 'Ali', 'ana@example.com', 'hash1', 1),
(2, 'Ben', 'Ahmed', 'ben@example.com', 'hash2', 1),
(3, 'Cara', 'Salim', 'cara@example.com', 'hash3', 1),
(3, 'Dan', 'Said', 'dan@example.com', 'hash4', 1);

SELECT * FROM [user];
SELECT * FROM customer_profile;
-- Sample Data: Customer Profiles

INSERT INTO customer_profile
(user_id, company_name, country, preferred_language)
VALUES
(3, 'Acme', 'Oman', 'English'),
(4, 'Globex', 'Oman', 'English');

SELECT * FROM customer_profile;

-- Sample Data: Ticket Categories

INSERT INTO ticket_category
(category_name, parent_category_id, is_active)
VALUES ('Billing', NULL, 1);

INSERT INTO ticket_category
(category_name, parent_category_id, is_active)
VALUES
(
    'Invoice',
    (SELECT category_id FROM ticket_category
     WHERE category_name = 'Billing'),
    1
);

INSERT INTO ticket_category
(category_name, parent_category_id, is_active)
VALUES ('Technical', NULL, 1);

SELECT * FROM ticket_category;
-- Sample Data: Tickets
INSERT INTO ticket
(ticket_number, requester_id, category_id,
subject, description, channel, priority,
status, closed_at)
VALUES
('T-100', 3, 2, 'Invoice issue',
'Incorrect invoice amount', 'Email',
'High', 'Open', NULL),

('T-101', 4, 3, 'Technical issue',
'Unable to access system', 'Web',
'Medium', 'Closed', CURRENT_TIMESTAMP);

SELECT * FROM ticket;
SELECT TOP 0 * FROM ticket_assignment;

SELECT TOP 0 * FROM tag;

SELECT TOP 0 * FROM ticket_tag;

SELECT TOP 0 * FROM ticket_message;

SELECT TOP 0 * FROM ticket_attachment;
-- Sample Data: Ticket Assignments

INSERT INTO ticket_assignment
(ticket_id, agent_id, assigned_by,
responsibility, is_active)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    1, 1, 'Owner', 1
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-101'),
    2, 2, 'Owner', 1
);

SELECT * FROM ticket_assignment;

-- Sample Data: Tags

INSERT INTO tag (tag_name)
VALUES
('urgent'),
('billing'),
('vip');

SELECT * FROM tag;

-- Sample Data: Ticket Tags

INSERT INTO ticket_tag
(ticket_id, tag_id, tagged_by)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'urgent'), 1
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'billing'), 1
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-101'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'vip'), 2
);

SELECT * FROM ticket_tag;
-- Sample Data: Ticket Messages

INSERT INTO ticket_message
(ticket_id, author_id, message_body, is_internal)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    3, 'I have an issue with my invoice.', 0
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    1, 'Checking the invoice details.', 1
);

SELECT * FROM ticket_message;

-- Sample Data: Ticket Attachments

INSERT INTO ticket_attachment
(message_id, uploaded_by, file_name,
file_path, file_type, file_size_bytes)
VALUES
(
    (SELECT message_id FROM ticket_message
     WHERE message_body = 'I have an issue with my invoice.'),
    3, 'invoice.pdf', '/attachments/invoice.pdf',
    'pdf', 1500
),
(
    (SELECT message_id FROM ticket_message
     WHERE message_body = 'Checking the invoice details.'),
    1, 'notes.txt', '/attachments/notes.txt',
    'txt', 500
);

SELECT * FROM ticket_attachment;

-- Task 1: Insert Customer User

INSERT INTO [user]
(role_id, first_name, last_name, email,
password_hash, is_active)
VALUES
(3, 'Sara', 'Ali', 'sara@example.com',
'hash5', 1);
INSERT INTO customer_profile
(user_id, company_name, country, preferred_language)
VALUES
(
    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),
    'Al Noor Company', 'Oman', 'Arabic'
);
SELECT
    u.user_id,
    u.first_name,
    u.email,
    p.company_name,
    p.country,
    p.preferred_language
FROM [user] u
JOIN customer_profile p
ON u.user_id = p.user_id
WHERE u.email = 'sara@example.com';

-- Task 2: Insert parent and child categories

INSERT INTO ticket_category
(category_name, parent_category_id, is_active)
VALUES ('Account', NULL, 1);

INSERT INTO ticket_category
(category_name, parent_category_id, is_active)
VALUES
(
    'Password Reset',
    (SELECT category_id FROM ticket_category
     WHERE category_name = 'Account'),
    1
);
SELECT
    c.category_id,
    c.category_name,
    p.category_name AS parent_category
FROM ticket_category c
LEFT JOIN ticket_category p
ON c.parent_category_id = p.category_id
WHERE c.category_name IN
('Account', 'Password Reset');
-- Task 3: Insert a new ticket

INSERT INTO ticket
(ticket_number, requester_id, category_id,
subject, description, channel, priority,
status, closed_at)
VALUES
(
    'T-102',
    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),
    (SELECT category_id FROM ticket_category
     WHERE category_name = 'Password Reset'),
    'Password reset issue',
    'Unable to reset account password',
    'Email', 'High', 'Open', NULL
);

-- Verification
SELECT
    t.ticket_number,
    u.first_name AS requester,
    c.category_name,
    t.subject,
    t.status
FROM ticket t
JOIN [user] u ON t.requester_id = u.user_id
JOIN ticket_category c ON t.category_id = c.category_id
WHERE t.ticket_number = 'T-102';

-- Task 4: Assign two agents to one ticket

INSERT INTO ticket_assignment
(ticket_id, agent_id, assigned_by,
responsibility, is_active)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-102'),
    1, 1, 'Owner', 1
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-102'),
    2, 1, 'Owner', 1
);

-- Verification
SELECT
    t.ticket_number,
    u.first_name AS agent_name,
    a.responsibility,
    a.is_active
FROM ticket_assignment a
JOIN ticket t ON a.ticket_id = t.ticket_id
JOIN [user] u ON a.agent_id = u.user_id
WHERE t.ticket_number = 'T-102';
-- Task 5: Insert a new tag

INSERT INTO tag (tag_name)
VALUES ('follow-up');

-- Link the tag to two tickets

INSERT INTO ticket_tag
(ticket_id, tag_id, tagged_by)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-100'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'follow-up'),
    1
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-102'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'follow-up'),
    1
);

-- Verification
SELECT
    t.ticket_number,
    g.tag_name
FROM ticket_tag tt
JOIN ticket t ON tt.ticket_id = t.ticket_id
JOIN tag g ON tt.tag_id = g.tag_id
WHERE g.tag_name = 'follow-up';

-- Task 6: Insert public and internal messages
INSERT INTO ticket_message
(ticket_id, author_id, message_body, is_internal)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-102'),
    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),
    'I cannot reset my password.', 0
),
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-102'),
    1, 'Checking the customer account.', 1
);

-- Verification
SELECT
    t.ticket_number,
    u.first_name AS author,
    m.message_body,
    m.is_internal
FROM ticket_message m
JOIN ticket t ON m.ticket_id = t.ticket_id
JOIN [user] u ON m.author_id = u.user_id
WHERE t.ticket_number = 'T-102';

-- Task 7: Insert ticket attachment

INSERT INTO ticket_attachment
(message_id, uploaded_by, file_name,
file_path, file_type, file_size_bytes)
VALUES
(
    (SELECT message_id FROM ticket_message
     WHERE message_body = 'I cannot reset my password.'),
    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),
    'password_issue.png',
    '/attachments/password_issue.png',
    'png', 2500
);

-- Verification
SELECT
    t.ticket_number,
    a.file_name,
    u.first_name AS uploaded_by,
    m.message_body
FROM ticket_attachment a
JOIN ticket_message m ON a.message_id = m.message_id
JOIN ticket t ON m.ticket_id = t.ticket_id
JOIN [user] u ON a.uploaded_by = u.user_id
WHERE a.file_name = 'password_issue.png';

-- Task 8: Tickets with requester, category and agent count

SELECT
    t.ticket_number,
    u.email AS requester_email,
    c.category_name,
    COUNT(DISTINCT a.agent_id) AS agent_count
FROM ticket t
JOIN [user] u ON t.requester_id = u.user_id
JOIN ticket_category c ON t.category_id = c.category_id
LEFT JOIN ticket_assignment a
ON t.ticket_id = a.ticket_id
GROUP BY
    t.ticket_id,
    t.ticket_number,
    u.email,
    c.category_name
ORDER BY t.ticket_number;

-- Task 9: Tickets with tag counts

SELECT
    t.ticket_number,
    t.subject,
    COUNT(tt.tag_id) AS tag_count
FROM ticket t
LEFT JOIN ticket_tag tt
ON t.ticket_id = tt.ticket_id
GROUP BY
    t.ticket_id,
    t.ticket_number,
    t.subject
ORDER BY t.ticket_number;
-- Task 10: Display ticket messages chronologically

SELECT
    t.ticket_number,
    u.first_name AS author,
    m.message_body,
    m.is_internal,
    m.created_at
FROM ticket_message m
JOIN ticket t ON m.ticket_id = t.ticket_id
JOIN [user] u ON m.author_id = u.user_id
WHERE t.ticket_number = 'T-102'
ORDER BY m.created_at ASC, m.message_id ASC;

-- Task 11: Update closed tickets

UPDATE ticket
SET closed_at = CURRENT_TIMESTAMP
WHERE status = 'Closed'
AND closed_at IS NULL;

SELECT @@ROWCOUNT AS updated_rows;

-- Verification
SELECT
    ticket_number,
    status,
    closed_at
FROM ticket
WHERE status = 'Closed';
GO

-- Task 12.1: Successful transaction
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO ticket
    (ticket_number, requester_id, category_id,
    subject, description, channel, priority,
    status, closed_at)
    VALUES
    (
        'T-103',
        3,
        (SELECT category_id FROM ticket_category
         WHERE category_name = 'Technical'),
        'System access issue',
        'Customer cannot access the system',
        'Email', 'High', 'Open', NULL
    );

    INSERT INTO ticket_assignment
    (ticket_id, agent_id, assigned_by,
    responsibility, is_active)
    VALUES
    (
        (SELECT ticket_id FROM ticket
         WHERE ticket_number = 'T-103'),
        1, 1, 'Owner', 1
    );

    INSERT INTO ticket_tag
    (ticket_id, tag_id, tagged_by)
    VALUES
    (
        (SELECT ticket_id FROM ticket
         WHERE ticket_number = 'T-103'),
        (SELECT tag_id FROM tag
         WHERE tag_name = 'urgent'),
        1
    );

    COMMIT TRANSACTION;

    PRINT 'Transaction committed successfully';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();

END CATCH;

GO

-- Task 12.2: Failed transaction and rollback

BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE ticket
    SET subject = 'Temporary subject'
    WHERE ticket_number = 'T-103';

    INSERT INTO ticket_tag
    (ticket_id, tag_id, tagged_by)
    VALUES
    (
        (SELECT ticket_id FROM ticket
         WHERE ticket_number = 'T-103'),
        (SELECT tag_id FROM tag
         WHERE tag_name = 'urgent'),
        1
    );

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
    PRINT 'Transaction rolled back successfully';

END CATCH;
-- Task 12.3: Verify rollback

SELECT
    ticket_number,
    subject,
    status
FROM ticket
WHERE ticket_number = 'T-103';

SELECT
    t.ticket_number,
    g.tag_name
FROM ticket_tag tt
JOIN ticket t ON tt.ticket_id = t.ticket_id
JOIN tag g ON tt.tag_id = g.tag_id
WHERE t.ticket_number = 'T-103';
-- Additional DML: DELETE demonstration

INSERT INTO ticket_tag
(ticket_id, tag_id, tagged_by)
VALUES
(
    (SELECT ticket_id FROM ticket
     WHERE ticket_number = 'T-103'),
    (SELECT tag_id FROM tag
     WHERE tag_name = 'vip'),
    1
);

DELETE FROM ticket_tag
WHERE ticket_id = (
    SELECT ticket_id FROM ticket
    WHERE ticket_number = 'T-103'
)
AND tag_id = (
    SELECT tag_id FROM tag
    WHERE tag_name = 'vip'
);

SELECT @@ROWCOUNT AS deleted_rows;