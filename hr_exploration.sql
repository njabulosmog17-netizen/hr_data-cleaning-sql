-- Question 1: How many employees by employee type

select  employee_type, count(*) as total
from hr_work_table_clean2
group by employee_type
order by total desc

-- Result : Full-Time 1038, Contract 1998, Part-Time 954
-- What I found: Company uses all three type equally


-- Quation 2: Among exited employees, what was their employee_type?
WITH exited_employee AS (
  SELECT *
  FROM hr_work_table_clean2
  WHERE exit_date IS NOT NULL
)
SELECT employee_type, COUNT(*) as total
FROM exited_employee
GROUP BY employee_type
ORDER BY total DESC;

-- Result: Full-Time 534, Contract 514, Part-Time 485 (Total Exited = 1533)
-- What I found: People leave almost equally from all types.
-- Full-Time is slightly highest (534), but Contract (514) and Part-Time (485) are very close.
-- This means leaving is NOT just a Full-Time problem, it affects all employee types.
-- Note: I did NOT use termination_description because every value is unique (each count = 1), so it is junk data.

  

-- Question 3 : How many employees are Top, Moderate, or Poor Performers?

  SELECT
  CASE
    WHEN performance_score = 'Exceeds' THEN 'Top Performer'
    WHEN performance_score = 'Fully Meets' THEN 'Moderate Performer'
    ELSE 'Poor Performer'
  END as performance_group,
  COUNT(*) as total
FROM hr_work_table_clean2
GROUP BY
  CASE
    WHEN performance_score = 'Exceeds' THEN 'Top Performer'
    WHEN performance_score = 'Fully Meets' THEN 'Moderate Performer'
    ELSE 'Poor Performer'
  END;

-- Result: Moderate Performer 2361, Top Performer 369, Poor Performer 270
-- What I found: Most employees are Moderate Performers (2361 out of 3000 = 79%).
-- Only 369 are Top Performers (12%) and only 270 are Poor Performers (9%).
-- Company performance is stable, most people meet expectations.
