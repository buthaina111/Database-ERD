-- Query 1:INNER JOIN
SELECT d.title AS document_title, f.folder_name
FROM document d
INNER JOIN folder f
ON d.folder_id = f.folder_id
ORDER BY d.title;
--query2: 
select d.title AS document_tittle, 
f.folder_name,dp.department_name
from document d 
inner join folder f 
on d.folder_id = f.folder_id
inner join department dp
on f.department_id = dp.department_id
order by d.title;
-- Query 3: LEFT JOIN
SELECT f.folder_name,
       d.title AS document_title
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
ORDER BY f.folder_name, d.title;
--query4
select f.folder_name from folder f 
left join document d 
on f.folder_id = d.folder_id 
where d.document_id is null 
order by f.folder_name;
--query5
select u.email as user_email,
ds.permission_level 
from document_share ds
right join [user] u
on ds.user_id = u.user_id
order by u.email, ds.permission_level;
SELECT * FROM document_share;
-- Query 6: FULL OUTER JOIN
SELECT f.folder_name,
       d.title AS document_title
FROM folder f
FULL OUTER JOIN document d
ON f.folder_id = d.folder_id
ORDER BY f.folder_name, d.title;
-- Query 7: CROSS JOIN
SELECT r.role_name,
       dp.department_name
FROM role r
CROSS JOIN department dp
ORDER BY r.role_name, dp.department_name;
-- Query 8: SELF JOIN
SELECT c.folder_name AS child_folder,
       p.folder_name AS parent_folder
FROM folder c
INNER JOIN folder p
ON c.parent_folder_id = p.folder_id
ORDER BY c.folder_name;
-- Query 9: Many-to-Many JOIN
SELECT ug.group_name,
       u.email AS member_email,
       gm.group_role
FROM group_member gm
INNER JOIN user_group ug
ON gm.group_id = ug.group_id
INNER JOIN [user] u
ON gm.user_id = u.user_id
ORDER BY ug.group_name, u.email;
-- Query 10: Multi-table JOIN
SELECT d.title AS document_title,
       dv.version_number,
       u.email AS uploader_email,
       dp.department_name AS uploader_department
FROM document_version dv
INNER JOIN document d
ON dv.document_id = d.document_id
INNER JOIN [user] u
ON dv.uploaded_by = u.user_id
INNER JOIN department dp
ON u.department_id = dp.department_id
ORDER BY d.title, dv.version_number;
-- Query 11: Multiple LEFT JOINs
SELECT d.title AS document_title,
       u1.email AS share_recipient_email,
       u2.email AS lock_holder_email
FROM document d
LEFT JOIN document_share ds
ON d.document_id = ds.document_id
LEFT JOIN [user] u1
ON ds.user_id = u1.user_id
LEFT JOIN document_lock dl
ON d.document_id = dl.document_id
LEFT JOIN [user] u2
ON dl.locked_by = u2.user_id
ORDER BY d.title, u1.email;
-- Query 12: LEFT JOIN with ON condition
SELECT d.title AS document_title,
       u.email AS share_recipient_email,
       ds.permission_level
FROM document d
LEFT JOIN document_share ds
ON d.document_id = ds.document_id
AND ds.is_active = 1
LEFT JOIN [user] u
ON ds.user_id = u.user_id
ORDER BY d.title, u.email;




