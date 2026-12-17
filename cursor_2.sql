USE ai_verse_phase3;

DROP PROCEDURE IF EXISTS DisplaySavedTools;

DELIMITER //

CREATE PROCEDURE DisplaySavedTools()
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_first_name VARCHAR(80);
    DECLARE v_last_name VARCHAR(80);
    DECLARE v_tool_name VARCHAR(150);
    DECLARE v_saved_date DATETIME;

    DECLARE saved_cursor CURSOR FOR
        SELECT u.first_name, u.last_name, t.name, s.saved_date
        FROM SavedTool s
        JOIN `User` u ON s.user_id = u.user_id
        JOIN Tool t ON s.tool_id = t.tool_id
        ORDER BY u.user_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    DROP TEMPORARY TABLE IF EXISTS SavedResults;

    CREATE TEMPORARY TABLE SavedResults (
        first_name VARCHAR(80),
        last_name VARCHAR(80),
        tool_name VARCHAR(150),
        saved_date DATETIME
    );

    OPEN saved_cursor;

    read_loop: LOOP
        FETCH saved_cursor
        INTO v_first_name, v_last_name, v_tool_name, v_saved_date;

        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO SavedResults
        VALUES (v_first_name, v_last_name, v_tool_name, v_saved_date);

    END LOOP;

    CLOSE saved_cursor;

    SELECT * FROM SavedResults;

    DROP TEMPORARY TABLE SavedResults;

END //

DELIMITER ;

CALL DisplaySavedTools();