USE ai_verse_phase3;

DROP PROCEDURE IF EXISTS GetUserSavedTools;

DELIMITER //

CREATE PROCEDURE GetUserSavedTools(IN p_user_id INT)
BEGIN
    DECLARE v_found INT DEFAULT 1;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = 0;

    SELECT u.user_id,
           u.first_name,
           u.last_name,
           t.tool_id,
           t.name AS tool_name
    FROM `User` u
    JOIN SavedTool s ON u.user_id = s.user_id
    JOIN Tool t ON s.tool_id = t.tool_id
    WHERE u.user_id = p_user_id;

END //

DELIMITER ;

CALL GetUserSavedTools(1);