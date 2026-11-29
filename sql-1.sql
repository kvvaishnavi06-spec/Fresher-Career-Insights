


SELECT
    preferred_sector,
    ROUND(AVG(expected_monthly_salary_inr), 2) AS average_salary
FROM student_survey
GROUP BY preferred_sector;





