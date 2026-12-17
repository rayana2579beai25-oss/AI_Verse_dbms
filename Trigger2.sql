USE ai_verse_phase3;

CREATE TABLE IF NOT EXISTS PriceHistory (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    tool_id INT,
    plan_name VARCHAR(100),
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TRIGGER IF EXISTS AfterPriceUpdate;

DELIMITER //

CREATE TRIGGER AfterPriceUpdate
AFTER UPDATE ON PricingPlan
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO PriceHistory
        (tool_id, plan_name, old_price, new_price)
        VALUES
        (NEW.tool_id, NEW.plan_name, OLD.price, NEW.price);
    END IF;
END //

DELIMITER ;
SELECT * FROM PricingPlan;
UPDATE PricingPlan
SET price = 15.00
WHERE tool_id = 1
AND plan_name = 'Pro';

SELECT * FROM PriceHistory;