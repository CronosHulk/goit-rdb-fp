USE pandemic;

SELECT
    case_id,
    entity_id,
    `Year`,
    year_difference_from_current(`Year`) AS year_difference
FROM infectious_case_facts
ORDER BY case_id
LIMIT 10;
