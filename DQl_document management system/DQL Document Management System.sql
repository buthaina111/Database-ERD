use DocumentManagementDB
Go
--task1 
select*from [user];
--task 2:return folder names stored alphabetically
SELECT folder_name AS folder_name
FROM folder
ORDER BY folder_name ASC;
-- Task 3: Return root folders
SELECT *
FROM folder
WHERE parent_folder_id IS NULL;
-- Task 4: Return folders belonging to department 1
SELECT *
FROM folder
WHERE department_id = 1;
-- Task 5: Return documents created by user 2, sorted by title
SELECT *
FROM document
WHERE created_by = 2
ORDER BY title ASC;
-- Task 6: Return documents with current_version_no greater than 0
SELECT *
FROM document
WHERE current_version_no > 0;
-- Task 7: Return documents whose title starts with A
SELECT *
FROM document
WHERE title LIKE 'A%';
-- Task 8: Return documents whose title contains the letter o
SELECT *
FROM document
WHERE title LIKE '%o%';
-- Task 9: Return users whose name ends with n
SELECT *
FROM [user]
WHERE first_name LIKE '%n';
-- Task 10: Return shares with VIEW permission sorted by document ID
SELECT *
FROM document_share
WHERE permission_level = 'VIEW'
ORDER BY document_id ASC;
-- Task 11: Return TOP 2 documents with the highest version numbers
SELECT TOP 2 *
FROM document
ORDER BY current_version_no DESC, document_id ASC;
-- Task 12: Return the latest version of document 200
SELECT TOP 1 *
FROM document_version
WHERE document_id = 200
ORDER BY version_number DESC;






