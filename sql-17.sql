
SELECT 
    COUNT(*) AS total_students,
    SUM(CASE
        WHEN placement_status = 'Placed' THEN 1
        ELSE 0
    END) AS placed_students,
    SUM(CASE
        WHEN placement_status = 'Seeking Job' THEN 1
        ELSE 0
    END) AS seeking_job_students,
    SUM(CASE
        WHEN placement_status = 'Preparing for Exams' THEN 1
        ELSE 0
    END) AS preparing_for_exams,
    SUM(CASE
        WHEN placement_status = 'Higher Studies' THEN 1
        ELSE 0
    END) AS higher_studies_students,
    ROUND(SUM(CASE
                WHEN placement_status = 'Placed' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
            2) AS overall_placement_rate,
    ROUND(AVG(expected_monthly_salary_inr), 2) AS average_expected_salary
FROM
    student_survey;

