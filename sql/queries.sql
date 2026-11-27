-- 1. Get all completed skills
SELECT skill_name, progress FROM skills WHERE status='done';

-- 2. Overall progress %
SELECT ROUND(AVG(progress),1) AS overall_progress FROM skills;

-- 3. Count skills by status
SELECT status, COUNT(*) AS total FROM skills GROUP BY status;

-- 4. Top paying jobs
SELECT title, company, salary FROM jobs ORDER BY salary DESC;

-- 5. User + Their Goals (JOIN - Very Important!)
SELECT users.name, goals.title, goals.done
FROM users
JOIN goals ON users.id = goals.user_id;

-- 6. Search skill
SELECT * FROM skills WHERE skill_name LIKE '%Python%';

-- 7. Update skill to done
UPDATE skills SET progress=100, status='done' WHERE skill_name='SQL';