SSD_LAB_2

Roll No : 2025201071
Name : Kagana Karthikeya

Database Name: ott

Steps to execute the scripts:
1. Open MySQL Workbench and connect to your MySQL server.
2. Create the schema "ott" and load the tables (Shows, Subscribers, WatchHistory) using the given assignment script and sample data.
3. For each procedure (q1.sql to q5.sql):
   - File → Open SQL Script → select the file → Execute.
   - After execution, the stored procedure will be created in the "ott" database.
4. Test each procedure with the CALL command as shown below.

Explanation of each script and how to test:

- q1.sql → ListAllSubscribers()
  Purpose: Uses a cursor to print all subscriber names.
  Execution: CALL ListAllSubscribers();
  Arguments: None

- q2.sql → GetWatchHistoryBySubscriber(IN sub_id INT)
  Purpose: Shows all watched titles and watch time for a subscriber.
  Execution: CALL GetWatchHistoryBySubscriber(1);
  Arguments: SubscriberID 

- q3.sql → AddSubscriberIfNotExists(IN subName VARCHAR(100))
  Purpose: Adds a new subscriber if not already present.
  Execution: CALL AddSubscriberIfNotExists('Alice Johnson');
  Arguments: Subscriber name (string)

- q4.sql → SendWatchTimeReport()
  Purpose: Calls Q2 for all subscribers who have watch history.
  Execution: CALL SendWatchTimeReport();
  Arguments: None

- q5.sql → PrintAllWatchHistory()
  Purpose: Calls Q2 for all subscribers and prints their watch history.
  Execution: CALL PrintAllWatchHistory();
  Arguments: None

Git Repository Link:
https://github.com/karthikeyakagana/SSD_LAB_2

