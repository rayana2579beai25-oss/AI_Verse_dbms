USE ai_verse_phase3;

DROP FUNCTION IF EXISTS GetAverageRating;

DELIMITER //

CREATE FUNCTION GetAverageRating(p_tool_id INT)
RETURNS DECIMAL(4,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_avg_rating DECIMAL(4,2);

    SELECT IFNULL(AVG(rating), 0)
    INTO v_avg_rating
    FROM Review
    WHERE tool_id = p_tool_id;

    RETURN v_avg_rating;
END //

DELIMITER ;

SELECT GetAverageRating(1) AS Average_Rating;