USE ai_verse_phase3;

DROP FUNCTION IF EXISTS CountToolsByCategory;

DELIMITER //

CREATE FUNCTION CountToolsByCategory(p_category_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_count INT;

    SELECT COUNT(*)
    INTO v_count
    FROM Tool
    WHERE category_id = p_category_id;

    RETURN v_count;
END //

DELIMITER ;

SELECT CountToolsByCategory(1) AS Total_Tools;