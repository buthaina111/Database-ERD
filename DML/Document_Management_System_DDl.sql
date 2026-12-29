-- Document Management System - DML Task
-- Step 0: Check existing tables

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
SELECT * FROM role;
SELECT * FROM department;
-- Insert sample roles
INSERT INTO role (role_name, description)
VALUES
('Admin', 'System administrator'),
('Manager', 'Manages documents'),
('Viewer', 'Views documents');

SELECT * FROM role;
-- Insert sample departments
INSERT INTO department (department_name)
VALUES
('Finance'),
('IT');
SELECT * FROM department;
SELECT * FROM [user];
-- Insert sample users
INSERT INTO [user]
(role_id, department_id, first_name, last_name,
email, password_hash, is_active)
VALUES
(1, 2, 'Ana', 'Ali', 'ana@example.com', 'demo_hash1', 1),
(2, 1, 'Ben', 'Ahmed', 'ben@example.com', 'demo_hash2', 1),
(3, 1, 'Cara', 'Salim', 'cara@example.com', 'demo_hash3', 1);
SELECT * FROM [user];
-- Insert sample user groups
SET IDENTITY_INSERT user_group ON;

INSERT INTO user_group
(group_id, group_name, department_id, description)
VALUES
(10, 'Finance', 1, 'Finance group'),
(11, 'Auditors', 1, 'Audit group');

SET IDENTITY_INSERT user_group OFF;

SELECT * FROM user_group;
SELECT * FROM group_member;
-- Insert sample group members
INSERT INTO group_member
(group_id, user_id, group_role)
VALUES
(10, 2, 'Lead'),
(11, 3, 'Member');

SELECT * FROM group_member;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'group_member';
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'folder';
-- Insert sample root folders
SET IDENTITY_INSERT folder ON;

INSERT INTO folder
(folder_id, department_id, parent_folder_id,
created_by, folder_name, folder_path, is_public)
VALUES
(100, 1, NULL, 2, 'Reports', '/Reports', 0),
(102, 2, NULL, 1, 'Policies', '/Policies', 0);

-- Insert child folder
INSERT INTO folder
(folder_id, department_id, parent_folder_id,
created_by, folder_name, folder_path, is_public)
VALUES
(101, 1, 100, 2, '2026', '/Reports/2026', 0);

SET IDENTITY_INSERT folder OFF;

SELECT * FROM folder;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'document';

-- Insert sample documents
SET IDENTITY_INSERT document ON;

INSERT INTO document
(document_id, folder_id, created_by, title,
description, status, current_version_no)
VALUES
(200, 101, 2, 'Annual Report',
'Annual financial report', 'published', 2),
(201, 102, 1, 'IT Policy',
'Company IT policy', 'published', 1);

SET IDENTITY_INSERT document OFF;
SELECT name, definition
FROM sys.check_constraints
WHERE name = 'chk_document_status';

SELECT * FROM document;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'document_version';

-- Insert sample document versions
INSERT INTO document_version
(document_id, uploaded_by, version_number,
file_name, file_path, file_type,
file_size_bytes, checksum, change_note)
VALUES
(200, 2, 1, 'report_v1.pdf',
'/Reports/2026/report_v1.pdf', 'pdf',
1000, 'abc', 'Initial version'),

(200, 2, 2, 'report_v2.pdf',
'/Reports/2026/report_v2.pdf', 'pdf',
1500, 'def', 'Updated version'),

(201, 1, 1, 'policy_v1.pdf',
'/Policies/policy_v1.pdf', 'pdf',
2000, 'ghi', 'Initial version');

SELECT * FROM document_version;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'document_share';

SELECT name, definition
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.document_share');

SELECT definition
FROM sys.check_constraints
WHERE name = 'chk_document_share_permission';


DECLARE @permission NVARCHAR(MAX);

SELECT @permission = definition
FROM sys.check_constraints
WHERE name = 'chk_document_share_permission';

PRINT @permission;


-- Insert sample document shares
INSERT INTO document_share
(document_id, user_id, permission_level,
shared_by, expires_at, is_active)
VALUES
(200, 3, 'VIEW', 2, NULL, 1),
(201, 2, 'EDIT', 1, NULL, 1);

SELECT * FROM document_share;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'document_lock';

-- Insert sample document lock
INSERT INTO document_lock
(document_id, locked_by, locked_at, expires_at, reason)
VALUES
(201, 2, CURRENT_TIMESTAMP,
DATEADD(HOUR, 2, CURRENT_TIMESTAMP),
'Editing IT policy');

SELECT * FROM document_lock;

-- Task 1: Insert department, user, group and member

INSERT INTO department (department_name)
VALUES ('HR');

SELECT * FROM department;

-- Insert new user
INSERT INTO [user]
(role_id, department_id, first_name, last_name,
email, password_hash, is_active)
VALUES
(3, 3, 'Sara', 'Ali',
'sara@example.com', 'demo_hash4', 1);

SELECT * FROM [user];

-- Insert new user group
INSERT INTO user_group
(group_name, department_id, description)
VALUES
('HR Team', 3, 'Human Resources group');

SELECT * FROM user_group;
-- Insert new group member
INSERT INTO group_member
(group_id, user_id, group_role)
VALUES
(
    (SELECT group_id FROM user_group
     WHERE group_name = 'HR Team'),

    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),

    'Member'
);

SELECT * FROM group_member;
-- Task 1: Verification
SELECT
    d.department_name,
    u.first_name,
    g.group_name,
    gm.group_role
FROM group_member gm
JOIN user_group g ON gm.group_id = g.group_id
JOIN [user] u ON gm.user_id = u.user_id
JOIN department d ON g.department_id = d.department_id
WHERE g.group_name = 'HR Team';


-- Task 2: Insert root and child folders

INSERT INTO folder
(department_id, parent_folder_id, created_by,
folder_name, folder_path, is_public)
VALUES
(
    (SELECT department_id FROM department
     WHERE department_name = 'HR'),
    NULL,
    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),
    'HR Documents',
    '/HR Documents',
    0
);

SELECT * FROM folder;
-- Insert child folder
INSERT INTO folder
(department_id, parent_folder_id, created_by,
folder_name, folder_path, is_public)
VALUES
(
    (SELECT department_id FROM department
     WHERE department_name = 'HR'),

    (SELECT folder_id FROM folder
     WHERE folder_path = '/HR Documents'),

    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),

    'Employee Records',
    '/HR Documents/Employee Records',
    0
);

SELECT * FROM folder;

-- Task 2: Verification
SELECT
    f.folder_id,
    f.folder_name,
    f.parent_folder_id,
    p.folder_name AS parent_folder_name,
    f.folder_path
FROM folder f
LEFT JOIN folder p
ON f.parent_folder_id = p.folder_id
WHERE f.folder_name IN
('HR Documents', 'Employee Records');

-- Task 3: Insert document into child folder
INSERT INTO document
(folder_id, created_by, title, description,
status, current_version_no)
VALUES
(
    (SELECT folder_id FROM folder
     WHERE folder_path = '/HR Documents/Employee Records'),

    (SELECT user_id FROM [user]
     WHERE email = 'sara@example.com'),

    'Employee Handbook',
    'HR employee guidelines',
    'PUBLISHED',
    1
);

SELECT * FROM document;

-- Task 3: Verification
SELECT
    d.document_id,
    d.title,
    f.folder_name,
    f.folder_path,
    d.status,
    d.current_version_no
FROM document d
JOIN folder f ON d.folder_id = f.folder_id
WHERE d.title = 'Employee Handbook';

-- Task 4: Insert two document versions

DECLARE @DocID INT;
DECLARE @SaraID INT;

SELECT @DocID = document_id
FROM document
WHERE title = 'Employee Handbook';

SELECT @SaraID = user_id
FROM [user]
WHERE email = 'sara@example.com';

INSERT INTO document_version
(document_id, uploaded_by, version_number,
file_name, file_path, file_type,
file_size_bytes, checksum, change_note)
VALUES
(@DocID, @SaraID, 1, 'handbook_v1.pdf',
'/HR Documents/Employee Records/handbook_v1.pdf',
'pdf', 1000, 'hr001', 'Initial version'),

(@DocID, @SaraID, 2, 'handbook_v2.pdf',
'/HR Documents/Employee Records/handbook_v2.pdf',
'pdf', 1500, 'hr002', 'Updated version');

-- Task 4: Update current version
UPDATE document
SET current_version_no = 2
WHERE title = 'Employee Handbook';

-- Task 4: Verification
SELECT
    d.title,
    d.current_version_no,
    v.version_number,
    v.file_name
FROM document d
JOIN document_version v
ON d.document_id = v.document_id
WHERE d.title = 'Employee Handbook'
ORDER BY v.version_number;

-- Task 5: Insert document shares

DECLARE @SharedDocID INT;
DECLARE @SharedBy INT;

SELECT @SharedDocID = document_id
FROM document
WHERE title = 'Employee Handbook';

SELECT @SharedBy = user_id
FROM [user]
WHERE email = 'sara@example.com';

INSERT INTO document_share
(document_id, user_id, permission_level,
shared_by, expires_at, is_active)
VALUES
(@SharedDocID, 2, 'EDIT', @SharedBy, NULL, 1),
(@SharedDocID, 3, 'VIEW', @SharedBy, NULL, 1);

SELECT
    d.title,
    u.first_name,
    s.permission_level,
    s.is_active
FROM document_share s
JOIN document d ON s.document_id = d.document_id
JOIN [user] u ON s.user_id = u.user_id
WHERE d.title = 'Employee Handbook';

-- Task 6: Insert document lock
INSERT INTO document_lock
(document_id, locked_by, locked_at, expires_at, reason)
VALUES
(
    (SELECT document_id FROM document
     WHERE title = 'Employee Handbook'),
    2,
    CURRENT_TIMESTAMP,
    NULL,
    'Editing employee handbook'
);
SELECT
    d.title,
    u.first_name AS locked_by,
    l.locked_at,
    l.expires_at,
    l.reason
FROM document_lock l
JOIN document d ON l.document_id = d.document_id
JOIN [user] u ON l.locked_by = u.user_id
WHERE d.title = 'Employee Handbook';

-- Task 7: Display folder hierarchy
SELECT
    f.folder_id,
    f.folder_name,
    p.folder_name AS parent_folder,
    f.folder_path
FROM folder f
LEFT JOIN folder p
ON f.parent_folder_id = p.folder_id
ORDER BY f.folder_path;

-- Task 8: Documents with folder and version count
SELECT
    d.document_id,
    d.title,
    f.folder_name,
    COUNT(v.version_id) AS version_count
FROM document d
JOIN folder f ON d.folder_id = f.folder_id
LEFT JOIN document_version v
ON d.document_id = v.document_id
GROUP BY d.document_id, d.title, f.folder_name;

-- Task 9: Latest version for each document
SELECT
    d.title,
    v.version_number,
    v.file_name
FROM document d
JOIN document_version v
ON d.document_id = v.document_id
WHERE v.version_number = (
    SELECT MAX(v2.version_number)
    FROM document_version v2
    WHERE v2.document_id = d.document_id
);

-- Task 10: Shared documents for a specific user
SELECT
    u.first_name,
    d.title,
    s.permission_level,
    s.is_active,
    s.expires_at
FROM document_share s
JOIN document d ON s.document_id = d.document_id
JOIN [user] u ON s.user_id = u.user_id
WHERE s.user_id = 3
AND s.is_active = 1
AND (s.expires_at IS NULL
     OR s.expires_at > CURRENT_TIMESTAMP);

     -- Task 11: Display currently locked documents
SELECT
    d.title,
    u.first_name AS lock_owner,
    l.locked_at,
    l.expires_at,
    l.reason
FROM document_lock l
JOIN document d ON l.document_id = d.document_id
JOIN [user] u ON l.locked_by = u.user_id
WHERE l.expires_at IS NULL
OR l.expires_at > CURRENT_TIMESTAMP;


-- Task 12: Successful transaction
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @NewDocID INT;
    DECLARE @CreatorID INT;

    SELECT @CreatorID = user_id
    FROM [user]
    WHERE email = 'sara@example.com';

    INSERT INTO document
    (folder_id, created_by, title, description,
    status, current_version_no)
    VALUES
    (
        (SELECT folder_id FROM folder
         WHERE folder_path = '/HR Documents/Employee Records'),
        @CreatorID,
        'HR Guidelines',
        'Human Resources guidelines',
        'PUBLISHED',


 -- Task 12: Failed transaction and rollback
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @RollbackDocID INT;
    DECLARE @UploaderID INT;

    SELECT @RollbackDocID = document_id
    FROM document
    WHERE title = 'HR Guidelines';

    SELECT @UploaderID = user_id
    FROM [user]
    WHERE email = 'sara@example.com';

    UPDATE document
    SET description = 'Temporary description'
    WHERE document_id = @RollbackDocID;

    INSERT INTO document_version
    (document_id, uploaded_by, version_number,
    file_name, file_path, file_type,
    file_size_bytes, checksum, change_note)
    VALUES
    (@RollbackDocID, @UploaderID, 1,
    'duplicate.pdf', '/HR Documents/duplicate.pdf',
    'pdf', 1000, 'hr004', 'Duplicate version');

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
    PRINT 'Transaction rolled back successfully';

END CATCH;
        1
    );

    SET @NewDocID = SCOPE_IDENTITY();

    INSERT INTO document_version
    (document_id, uploaded_by, version_number,
    file_name, file_path, file_type,
    file_size_bytes, checksum, change_note)
    VALUES
    (@NewDocID, @CreatorID, 1,
    'guidelines.pdf',
    '/HR Documents/Employee Records/guidelines.pdf',
    'pdf', 1000, 'hr003', 'Initial version');

    INSERT INTO document_share
    (document_id, user_id, permission_level,
    shared_by, expires_at, is_active)
    VALUES
    (@NewDocID, 3, 'VIEW', @CreatorID, NULL, 1);

    COMMIT TRANSACTION;

    PRINT 'Transaction committed successfully';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();

END CATCH;

SELECT *
FROM document
WHERE title = 'HR Guidelines';

SELECT * FROM document_version
WHERE document_id = 203;

SELECT * FROM document_share
WHERE document_id = 203;
GO

-- Task 12.2: Rollback transaction
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE document
    SET description = 'Temporary description'
    WHERE document_id = 203;

    INSERT INTO document_version
    (document_id, uploaded_by, version_number,
    file_name, file_path, file_type,
    file_size_bytes, checksum, change_note)
    VALUES
    (203, 4, 1, 'duplicate.pdf',
    '/HR Documents/duplicate.pdf',
    'pdf', 1000, 'hr004', 'Duplicate version');

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
    PRINT 'Transaction rolled back successfully';
END CATCH;

-- Additional DML: DELETE demonstration

INSERT INTO document_share
(document_id, user_id, permission_level,
shared_by, expires_at, is_active)
VALUES
(203, 2, 'VIEW', 4, NULL, 1);

DELETE FROM document_share
WHERE document_id = 203
AND user_id = 2;

SELECT @@ROWCOUNT AS deleted_rows;