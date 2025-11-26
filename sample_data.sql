USE ipl_analytics;

INSERT INTO teams (team_name, city) VALUES
('Mumbai Indians', 'Mumbai'),
('Chennai Super Kings', 'Chennai'),
('Royal Challengers Bangalore', 'Bengaluru'),
('Kolkata Knight Riders', 'Kolkata');

INSERT INTO venues (venue_name, city, capacity) VALUES
('Wankhede Stadium', 'Mumbai', 33000),
('M. A. Chidambaram Stadium', 'Chennai', 38000),
('M. Chinnaswamy Stadium', 'Bengaluru', 40000);

INSERT INTO players (player_name, role, team_id) VALUES
('Rohit Sharma', 'Batsman', 1),
('Jasprit Bumrah', 'Bowler', 1),
('MS Dhoni', 'Wicket-Keeper', 2),
('Ruturaj Gaikwad', 'Batsman', 2),
('Virat Kohli', 'Batsman', 3),
('Andre Russell', 'All-Rounder', 4);

INSERT INTO matches (season, match_date, venue_id, team1_id, team2_id,
                     toss_winner_id, toss_decision, winner_team_id,
                     result_margin, result_type)
VALUES
(2023, '2023-04-10', 1, 1, 2, 1, 'Bat', 1, 25, 'Runs'),
(2023, '2023-04-15', 2, 2, 3, 3, 'Bowl', 3, 6, 'Wickets'),
(2023, '2023-04-20', 3, 3, 4, 4, 'Bat', 4, 15, 'Runs');

-- Player stats example
INSERT INTO player_match_stats 
(match_id, player_id, team_id, runs_scored, balls_faced, fours, sixes,
 overs_bowled, runs_conceded, wickets)
VALUES
(1, 1, 1, 68, 45, 8, 2, 0.0, 0, 0),
(1, 2, 1, 5, 7, 0, 0, 4.0, 24, 2),
(1, 3, 2, 40, 35, 3, 1, 0.0, 0, 0),
(2, 4, 2, 55, 38, 6, 1, 0.0, 0, 0),
(2, 5, 3, 72, 50, 7, 2, 0.0, 0, 0),
(3, 5, 3, 33, 25, 3, 1, 0.0, 0, 0),
(3, 6, 4, 45, 20, 3, 4, 3.0, 22, 2);
