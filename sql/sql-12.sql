
SELECT
    CASE
        WHEN age BETWEEN 18 AND 20 THEN '18-20'
        WHEN age BETWEEN 21 AND 23 THEN '21-23'
        WHEN age BETWEEN 24 AND 26 THEN '24-26'
        ELSE 'Other'
    END AS age_group,
    COUNT(*) AS total_students,
    SUM(
        CASE
            WHEN placement_status = 'Placed' THEN 1
            ELSE 0
        END
    ) AS placed_students,
    ROUND(
        SUM(
            CASE
                WHEN placement_status = 'Placed' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS placement_rate
FROM student_survey
GROUP BY age_group
ORDER BY age_group;
