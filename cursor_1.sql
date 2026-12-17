USE ai_verse_phase3;

DROP PROCEDURE IF EXISTS DisplayAllTools;

DELIMITER //

CREATE PROCEDURE DisplayAllTools()
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_tool_id INT;
    DECLARE v_tool_name VARCHAR(150);
    DECLARE v_category_name VARCHAR(100);

    DECLARE tool_cursor CURSOR FOR
        SELECT t.tool_id, t.name, c.category_name
        FROM Tool t
        JOIN Category c
        ON t.category_id = c.category_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    DROP TEMPORARY TABLE IF EXISTS ToolResults;

    CREATE TEMPORARY TABLE ToolResults (
        tool_id INT,
        tool_name VARCHAR(150),
        category_name VARCHAR(100)
    );

    OPEN tool_cursor;

    read_loop: LOOP
        FETCH tool_cursor
        INTO v_tool_id, v_tool_name, v_category_name;

        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO ToolResults
        VALUES (v_tool_id, v_tool_name, v_category_name);

    END LOOP;
    

    CLOSE tool_cursor;

    SELECT * FROM ToolResults;

    DROP TEMPORARY TABLE ToolResults;

END //

DELIMITER ;

CALL DisplayAllTools();