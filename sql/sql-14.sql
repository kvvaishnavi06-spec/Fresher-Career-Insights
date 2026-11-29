
SELECT
    preferred_job_role,

    COUNT(*) AS total_students,

    ROUND(
        AVG(expected_monthly_salary_inr), 2
    ) AS average_expected_salary,

    MIN(expected_monthly_salary_inr)
        AS minimum_expected_salary,

    MAX(expected_monthly_salary_inr)
        AS maximum_expected_salary

FROM student_survey

GROUP BY preferred_job_role

ORDER BY average_expected_salary DESC;




