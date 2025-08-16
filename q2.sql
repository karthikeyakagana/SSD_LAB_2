USE ott;
DROP PROCEDURE IF EXISTS GetWatchHistoryBySubscriber;

DELIMITER //

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE show_title VARCHAR(100);
    DECLARE watch_time INT;

    DECLARE cur CURSOR FOR
        SELECT s.Title, w.WatchTime
        FROM WatchHistory w
        JOIN Shows s ON w.ShowID = s.ShowID
        WHERE w.SubscriberID = sub_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS TempHistory (Details VARCHAR(255));
    TRUNCATE TABLE TempHistory;

    INSERT INTO TempHistory VALUES (
        (SELECT CONCAT('Watch history for: ', SubscriberName)
         FROM Subscribers WHERE SubscriberID = sub_id)
    );

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO show_title, watch_time;
        IF done THEN LEAVE read_loop; END IF;
        INSERT INTO TempHistory VALUES (CONCAT(show_title, ' - ', watch_time, ' minutes'));
    END LOOP;
    CLOSE cur;

    IF NOT EXISTS (SELECT 1 FROM WatchHistory WHERE SubscriberID = sub_id) THEN
        INSERT INTO TempHistory VALUES ('No watch history');
    END IF;

    SELECT * FROM TempHistory;
END//

DELIMITER ;
