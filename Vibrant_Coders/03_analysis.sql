-- Top employees by workload
SELECT e.emp_id, e.name, COUNT(t.task_id) AS total_tasks
FROM employees e
JOIN tasks t ON e.emp_id = t.emp_id
GROUP BY e.emp_id, e.name
ORDER BY total_tasks DESC
LIMIT 10;

-- Department productivity
SELECT e.department, SUM(t.hours_spent) AS total_hours
FROM employees e
JOIN tasks t ON e.emp_id = t.emp_id
GROUP BY e.department;

-- Project workload
SELECT p.project_name, COUNT(t.task_id) AS total_tasks
FROM projects p
JOIN tasks t ON p.project_id = t.project_id
GROUP BY p.project_name;

-- Delayed projects
SELECT p.project_name, COUNT(*) AS delayed_tasks
FROM tasks t
JOIN projects p ON t.project_id = p.project_id
WHERE t.task_status = 'DELAYED'
GROUP BY p.project_name;