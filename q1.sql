USE ott;
DROP PROCEDURE IF EXISTS ListAllSubscribers;

DELIMITER //

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS TempSubscribers (name VARCHAR(100));
    TRUNCATE TABLE TempSubscribers;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO sub_name;
        IF done THEN LEAVE read_loop; END IF;
        INSERT INTO TempSubscribers VALUES (sub_name);
    END LOOP;
    CLOSE cur;

    SELECT name AS SubscriberName FROM TempSubscribers;
END//

DELIMITER ;
