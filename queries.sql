ALTER TABLE teachers ALTER COLUMN phone DROP NOT NULL;

INSERT INTO teachers (last_name, first_name, middle_name, education, experience, department_number, phone)
SELECT 'Баранов', 'Олег', 'Игоревич', 'Среднее специальное', 6, 101, '+74995551122'
WHERE NOT EXISTS (SELECT 1 FROM teachers WHERE last_name = 'Баранов');

INSERT INTO teachers (last_name, first_name, middle_name, education, experience, department_number, phone)
SELECT 'Громова', 'Ирина', 'Павловна', 'Среднее профессиональное', 4, 102, NULL
WHERE NOT EXISTS (SELECT 1 FROM teachers WHERE last_name = 'Громова');

INSERT INTO teachers (last_name, first_name, middle_name, education, experience, department_number, phone)
SELECT 'Дмитриев', 'Сергей', 'Викторович', 'Высшее, бакалавр', 8, 103, '+74997778899'
WHERE NOT EXISTS (SELECT 1 FROM teachers WHERE last_name = 'Дмитриев');

SELECT *
FROM teachers
WHERE education NOT ILIKE '%высшее%'
  AND experience BETWEEN 3 AND 10;

SELECT DISTINCT t.teacher_id, t.last_name, t.first_name, t.middle_name, t.education, t.experience, t.department_number
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE LEFT(t.last_name, 1) BETWEEN 'А' AND 'К'
  AND w.hour_cost >= 150;
DROP TABLE IF EXISTS selected_teachers;

SELECT DISTINCT t.teacher_id, t.last_name, t.first_name, t.middle_name, t.education, t.experience, t.department_number, t.phone
INTO selected_teachers
FROM teachers t
JOIN workload w ON t.teacher_id = w.teacher_id
WHERE LEFT(t.last_name, 1) BETWEEN 'А' AND 'К'
  AND w.hour_cost >= 150;
INSERT INTO selected_teachers (teacher_id, last_name, first_name, middle_name, education, experience, department_number, phone)
SELECT teacher_id, last_name, first_name, middle_name, education, experience, department_number, phone
FROM teachers
WHERE education NOT ILIKE '%высшее%'
  AND experience BETWEEN 3 AND 10;
UPDATE selected_teachers
SET phone = REPLACE(phone, '499', '495')
WHERE phone LIKE '%499%';
DELETE FROM selected_teachers
WHERE phone IS NULL OR TRIM(phone) = '';
SELECT 
    t.teacher_id,
    t.last_name,
    t.first_name,
    COUNT(w.discipline_id) AS disciplines_count,
    ROUND(AVG(w.hour_cost), 2) AS avg_hour_cost
FROM teachers t
LEFT JOIN workload w ON t.teacher_id = w.teacher_id
GROUP BY t.teacher_id, t.last_name, t.first_name
ORDER BY t.teacher_id;
