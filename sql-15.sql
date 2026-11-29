
SELECT
    government_exam_interest,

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

GROUP BY government_exam_interest

ORDER BY placement_rate DESC;
