--query1:count all documents
--COUNT(*) counts all document rows, including rows containing NULL values
select count(*)as document_count from document;
--the result is 4 instead of 3 because of my previous database that contain 4document.
--query2:count documents with current version
--greater than 0
select count(*) as document_count 
from document 
where current_version_no>0
-- Query 3: Count distinct document creators
--COUNT(DISTINCT) counts unique, non-NULL document creators.
SELECT COUNT(DISTINCT created_by) AS creator_count
FROM document;
-- Query 4: Count documents per folder
--GROUP BY groups documents by folder, and ORDER BY sorts the results.
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count, folder_id;
--- Query 5A: Minimum and maximum current version
--MIN and MAX return the lowest and highest version numbers.
SELECT MIN(current_version_no) AS min_version,
       MAX(current_version_no) AS max_version
    FROM document;
    -- Query 5B: Overall average version
    --AVG calculates the overall average.
--CAST preserves decimal precision.
SELECT AVG(CAST(version_number AS DECIMAL(10,2))) AS average_version
FROM document_version;
-- Query 5C: Average version per document
-- Note: GROUP BY calculates the average for each document.
SELECT document_id,
       AVG(CAST(version_number AS DECIMAL(10,2))) AS average_version
FROM document_version
GROUP BY document_id
ORDER BY document_id;
--query 6:Documents with average version greater than 1
  -- HAVING filters groups after GROUP BY.
  SELECT document_id,
       AVG(CAST(version_number AS DECIMAL(10,2))) AS average_version
FROM document_version
GROUP BY document_id
HAVING AVG(CAST(version_number AS DECIMAL(10,2))) > 1
ORDER BY document_id;
-- Query 7: Count versions greater than or equal to 2
-- WHERE filters rows before GROUP BY,
-- then COUNT(*) counts the remaining versions per document.
SELECT document_id, COUNT(*) AS version_count
FROM document_version
WHERE version_number >= 2
GROUP BY document_id
ORDER BY document_id;
-- Query 8: Documents with more than one version
-- HAVING filters groups after GROUP BY.
SELECT document_id, COUNT(*) AS version_count
FROM document_version
GROUP BY document_id
HAVING COUNT(*) > 1
ORDER BY document_id;
-- Query 9: Order folders by document count
--SELECT aliases can be used in ORDER BY.
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;
-- Query 10A: LEFT JOIN with WHERE
-- WHERE filters rows after the JOIN.
SELECT f.folder_id, d.title
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
WHERE d.title LIKE 'A%'
ORDER BY f.folder_id, d.title;
-- Query 10B: LEFT JOIN with ON
-- ON filters matching documents while preserving all folders.
SELECT f.folder_id, d.title
FROM folder f
LEFT JOIN document d
ON f.folder_id = d.folder_id
AND d.title LIKE 'A%'
ORDER BY f.folder_id, d.title;
-- Query 11: Top two folders by document count
--TOP limits the ordered result to two rows.
-- folder_id breaks ties between equal document counts.
SELECT TOP (2) folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id ASC;
-- Query 12: Correct aggregate filtering
--HAVING filters groups after GROUP BY.
--SELECT aliases cannot be used in WHERE or HAVING.
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
HAVING COUNT(*) > 0
ORDER BY d.folder_id;
-- Note: The queries were executed using my existing
-- database. Some results differ from the sample data
-- because the database contains additional records.







