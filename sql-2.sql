
SELECT
    placement_status,
    COUNT(*) AS total_students
FROM student_survey
GROUP BY placement_status
ORDER BY total_students DESC;

