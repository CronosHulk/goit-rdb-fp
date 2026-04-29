USE pandemic;

DROP FUNCTION IF EXISTS year_difference_from_current;

DELIMITER //

CREATE FUNCTION year_difference_from_current(input_year INT)
RETURNS INT
NO SQL
BEGIN
    RETURN TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(CONCAT(input_year, '-01-01'), '%Y-%m-%d'),
        CURDATE()
    );
END//

DELIMITER ;
