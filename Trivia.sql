use trivia;

/*CREATE TABLE Hints (
    hint_id INT PRIMARY KEY,
    question_id INT,
    hint_text TEXT,
    FOREIGN KEY (question_id) REFERENCES trivia_questions(question_id)
);
    
CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    address TEXT
);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(100),
    age INT,
    location_id INT,
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

CREATE TABLE Hosts (
    host_id INT PRIMARY KEY,
    host_name VARCHAR(100),
    experience_level VARCHAR(50)
);*/

/* Step 2: Insert Data into New Tables */
/* INSERT INTO Hints (hint_id, question_id, hint_text)
VALUES
    (1, 1, "Think of basic arithmetic."),
    (2, 2, "It's part of a fraction."),
    (3, 3, "4 multiplied by itself."),
    (4, 4, "Divide 10 by 2."),
    (5, 5, "It's part of a sequence by 3.");*/
/*SELECT * FROM Hints;*/

/*INSERT INTO Location (location_id, location_name, address)
VALUES
    (1, "Trivia Lounge", "123 Trivia St"),
    (2, "Quiz Corner", "456 Knowledge Ave"),
    (3, "Brain Busters", "789 Genius Rd"),
    (4, "Mind Masters", "101 Quiz Dr"),
    (5, "The Think Tank", "202 Puzzle Pl");*/
/*SELECT * FROM Location;*/

/*INSERT INTO Players (player_id, player_name, age, location_id)
VALUES
    (1, "Deimos4763", 25, 1),
    (2, "GWThePres", 30, 2),
    (3, "QuizKing", 28, 3),
    (4, "Brainiac", 22, 4),
    (5, "SmartyPants", 27, 5);*/
/*SELECT * FROM Players;*/

/*INSERT INTO Hosts (host_id, host_name, experience_level)
VALUES
    (1, "Alice", "Expert"),
    (2, "Bob", "Intermediate"),
    (3, "Charlie", "Beginner"),
    (4, "Diana", "Expert"),
    (5, "Eve", "Intermediate"); */
/*SELECT * FROM Hosts;*/

/* Create Scores Table */
/*CREATE TABLE Scores (
    score_id INT PRIMARY KEY,
    player_id INT,
    game_id INT,
    score INT,
    game_date DATE,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (game_id) REFERENCES trivia_games(game_id)
);

/* Populate Scores Table */
/*INSERT INTO Scores (score_id, player_id, game_id, score, game_date)
VALUES
    (1, 1, 1, 1000, '2024-11-01'),
    (2, 2, 2, 500, '2024-11-02'),
    (3, 3, 1, 750, '2024-11-03'),
    (4, 4, 2, 800, '2024-11-04'),
    (5, 5, 1, 650, '2024-11-05');*/

/*CREATE VIEW PlayerStatistics AS
SELECT 
    p.player_name,
    SUM(s.score) AS total_score,
    COUNT(s.game_id) AS games_played
FROM 
    Players p
JOIN 
    Scores s ON p.player_id = s.player_id
GROUP BY 
    p.player_name;*/
/*DELIMITER //

CREATE PROCEDURE GetPlayerStatistics()
BEGIN
    SELECT * FROM PlayerStatistics;
END //

DELIMITER ;
CALL GetPlayerStatistics();

/*CREATE VIEW HostQuestionDetails AS
SELECT 
    h.host_name,
    h.experience_level,
    tq.category,
    tq.question_text AS sample_question
FROM customers
    Hosts h
JOIN 
    trivia_questions tq ON h.host_id = MOD(tq.question_id, 5) + 1; -- Simulate assignment of hosts to questions*/

/*DELIMITER //

CREATE PROCEDURE GetHostQuestionDetails()
BEGIN
    SELECT * FROM HostQuestionDetails;
END //

DELIMITER ;*/
/*CALL GetHostQuestionDetails();*/

/* Will be adding a authors table for normalization to reduce redundancy and ensure data intergrity 
And trvia questions table will be revised to add FK to author table*/
/*CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100)
);

CREATE TABLE TriviaQuestions (
    question_id INT PRIMARY KEY,
    question_text TEXT,
    answer TEXT,
    difficulty VARCHAR(20),
    category VARCHAR(50),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
); */

/*Following code will update the queries for implementation*/
/*INSERT INTO Authors (author_id, author_name)
VALUES
    (1, "John Doe"),
    (2, "Jane Smith");

INSERT INTO TriviaQuestions (question_id, question_text, answer, difficulty, category, author_id)
VALUES
    (1, "What is 2+2?", "4", "Easy", "Math", 1),
    (2, "What is the capital of France?", "Paris", "Medium", "Geography", 2);*/
    
/*Will combine Host detials with questions
And will normalize stored procedure for host and question statisitcs*/
/*CREATE VIEW HostQuestionDetails AS
SELECT 
    h.host_name,
    h.experience_level,
    tq.question_text AS sample_question,
    tq.category
FROM 
    Hosts h
JOIN 
    TriviaQuestions tq ON h.host_id = MOD(tq.question_id, 5) + 1;
    
DELIMITER //

CREATE PROCEDURE GetHostQuestionDetails()
BEGIN
    SELECT * FROM HostQuestionDetails;
END //*/ 
DELIMITER ;

CALL GetHostQuestionDetails();



