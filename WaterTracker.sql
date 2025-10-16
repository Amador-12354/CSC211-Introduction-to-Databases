/* Database of Water tracker
CREATE DATABASE WaterTracker;*/
USE WaterTracker;

/*Create a table for different users
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 2: Hydration Goals
CREATE TABLE HydrationGoals (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    daily_goal DECIMAL(5, 2), -- Daily water goal in liters
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Table 3: Water Intake (tracks daily intake for users)
CREATE TABLE WaterIntake (
    intake_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    intake_date DATE,  -- date of the intake
    amount DECIMAL(5, 2), -- Amount of water consumed in liters
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Table 4: Weekly Water Intake (tracks total intake for the week for each user)
CREATE TABLE WeeklyWaterIntake (
    weekly_intake_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    week_start_date DATE, -- the starting date of the week (e.g., Sunday or Monday)
    week_end_date DATE,   -- the ending date of the week (e.g., Saturday or Sunday)
    total_intake DECIMAL(5, 2), -- Total intake for the week
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
-- Table 5: WaterTypes (types of water consumed)
CREATE TABLE WaterTypes (
    water_type_id INT AUTO_INCREMENT PRIMARY KEY,
    water_type_name VARCHAR(50) NOT NULL
);*/

/* Get daily water intake for spcific user*/
/*SELECT u.username, wi.intake_date, wi.amount
FROM WaterIntake wi
JOIN Users u ON wi.user_id = u.user_id
WHERE u.username = 'user_name'  -- replace with the actual user's name
ORDER BY wi.intake_date;

/*Total water intake for the week for a specific user*/
/*SELECT u.username, wwi.week_start_date, wwi.week_end_date, wwi.total_intake
FROM WeeklyWaterIntake wwi
JOIN Users u ON wwi.user_id = u.user_id
WHERE u.username = 'user_name'  -- replace with the actual user's name
ORDER BY wwi.week_start_date DESC;

/*Total water intake for the week*/
/*SELECT u.username, wwi.week_start_date, wwi.week_end_date, wwi.total_intake
FROM WeeklyWaterIntake wwi
JOIN Users u ON wwi.user_id = u.user_id
WHERE u.username = 'user_name'  -- replace with the actual user's name
ORDER BY wwi.week_start_date DESC;*/

/*INSERT INTO Users (username, email) VALUES 
('JohnDoe', 'john.doe@example.com'),
('JaneSmith', 'jane.smith@example.com'),
('WaterLover', 'hydration101@example.com'),
('AquaFan', 'aqua.fan@example.com'),
('H2OGuru', 'guru.water@example.com');*/

/*SELECT * FROM Users

/*CRUD Operation*/
/*INSERT INTO WaterIntake (user_id, intake_date, amount)
VALUES (1, '2024-12-12', 2.5);*/

/*SELECT * FROM WaterIntake WHERE user_id = 1;
UPDATE HydrationGoals SET daily_goal = 3.0 WHERE user_id = 1;
SELECT * FROM WaterIntake WHERE user_id = 1;
DELETE FROM WaterIntake WHERE intake_id = 1;*/
SELECT * FROM WaterIntake WHERE user_id = 1;

/*Hydration Goals inserted
INSERT INTO HydrationGoals (user_id, daily_goal) VALUES 
(1, 2.5),
(2, 3.0),
(3, 2.8),
(4, 3.5),
(5, 3.2);
SELECT * FROM hydrationgoals*/

/*Water Intake inserts for each user
INSERT INTO WaterIntake (user_id, intake_date, amount) VALUES 
(1, '2024-12-10', 1.5),
(1, '2024-12-11', 2.0),
(2, '2024-12-10', 2.5),
(3, '2024-12-10', 3.0),
(4, '2024-12-11', 2.7);
SELECT * FROM waterintake*/

/*Weekly water intake data put in
INSERT INTO WeeklyWaterIntake (user_id, week_start_date, week_end_date, total_intake) VALUES 
(1, '2024-12-04', '2024-12-10', 14.0),
(2, '2024-12-04', '2024-12-10', 15.5),
(3, '2024-12-04', '2024-12-10', 19.0),
(4, '2024-12-04', '2024-12-10', 16.5),
(5, '2024-12-04', '2024-12-10', 18.2);
SELECT * FROM WeeklyWaterIntake*/

/*Water type data in watertypes table*/
INSERT INTO WaterTypes (water_type_name) VALUES 
('Tap Water'),
('Bottled Water'),
('Filtered Water'),
('Mineral Water'),
('Sparkling Water');
SELECT * FROM WaterTypes

