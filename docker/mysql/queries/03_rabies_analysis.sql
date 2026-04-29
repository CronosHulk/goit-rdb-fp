USE pandemic;

SELECT
    de.entity,
    de.code,
    AVG(icf.Number_rabies) AS avg_number_rabies,
    MIN(icf.Number_rabies) AS min_number_rabies,
    MAX(icf.Number_rabies) AS max_number_rabies,
    SUM(icf.Number_rabies) AS sum_number_rabies
FROM infectious_case_facts AS icf
INNER JOIN disease_entities AS de
    ON de.entity_id = icf.entity_id
WHERE icf.Number_rabies IS NOT NULL
GROUP BY
    de.entity_id,
    de.entity,
    de.code
ORDER BY avg_number_rabies DESC
LIMIT 10;
