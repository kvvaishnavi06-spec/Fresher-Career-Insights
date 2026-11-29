
SELECT
    CASE
        WHEN cgpa >= 5 AND cgpa < 6 THEN '5.0 - 5.99'
        WHEN cgpa >= 6 AND cgpa < 7 THEN '6.0 - 6.99'
        WHEN cgpa >= 7 AND cgpa < 8 THEN '7.0 - 7.99'
        WHEN cgpa >= 8 AND cgpa < 9 THEN '8.0 - 8.99'
        WHEN cgpa >= 9 AND cgpa <= 10 THEN '9.0 - 10.0'
    END AS cgpa_range,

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

WHERE cgpa >= 5 AND cgpa <= 10

GROUP BY cgpa_range

ORDER BY cgpa_range;
