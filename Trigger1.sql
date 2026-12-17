USE ai_verse_phase3;

DROP TRIGGER IF EXISTS AfterReviewInsert;

DROP TABLE IF EXISTS ReviewAudit;

CREATE TABLE ReviewAudit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    tool_id INT,
    rating INT,
    action_type VARCHAR(20),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER AfterReviewInsert
AFTER INSERT ON Review
FOR EACH ROW
BEGIN
    INSERT INTO ReviewAudit
    (user_id, tool_id, rating, action_type)
    VALUES
    (NEW.user_id, NEW.tool_id, NEW.rating, 'INSERT');
END //

DELIMITER ;
SELECT * FROM Review;
INSERT INTO Review (user_id, tool_id, rating, comment)
VALUES (1, 2, 5, 'Excellent AI tool');
SELECT * FROM ReviewAudit;
