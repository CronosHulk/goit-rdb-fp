USE pandemic;

SELECT
    case_id,
    entity_id,
    `Year`,
    STR_TO_DATE(CONCAT(`Year`, '-01-01'), '%Y-%m-%d') AS first_january_date,
    CURDATE() AS current_date_value,
    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(CONCAT(`Year`, '-01-01'), '%Y-%m-%d'),
        CURDATE()
    ) AS year_difference
FROM infectious_case_facts
ORDER BY case_id
LIMIT 10;
