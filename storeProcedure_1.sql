USE ai_verse_phase3;

DROP PROCEDURE IF EXISTS GetToolDetails;

DELIMITER //

CREATE PROCEDURE GetToolDetails(IN p_tool_id INT)
BEGIN
    DECLARE v_tool_id INT;
    DECLARE v_tool_name VARCHAR(150);
    DECLARE v_category_name VARCHAR(100);
    DECLARE v_found INT DEFAULT 1;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = 0;

    SELECT t.tool_id, t.name, c.category_name
    INTO v_tool_id, v_tool_name, v_category_name
    FROM Tool t
    JOIN Category c
    ON t.category_id = c.category_id
    WHERE t.tool_id = p_tool_id;

    IF v_found = 1 THEN
        SELECT v_tool_id AS Tool_ID,
               v_tool_name AS Tool_Name,
               v_category_name AS Category;
    ELSE
        SELECT 'Tool not found!' AS Message;
    END IF;

END //

DELIMITER ;

CALL GetToolDetails(1);