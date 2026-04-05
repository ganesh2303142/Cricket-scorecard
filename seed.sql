-- Seed Data for Cricket Scorecard

-- Default Admin (password: Admin@123) - SHA-256 hash with salt
INSERT OR IGNORE INTO admins (username, password, email, role) VALUES 
('admin', 'UMNLQr7DL4jBaZxpyvnnq4hPoBkV15psrPepm2MItq8=', 'admin@cricketscorecard.com', 'superadmin');

-- Sample Tournaments
INSERT OR IGNORE INTO tournaments (id, name, short_name, start_date, end_date, format, status) VALUES
(1, 'Indian Premier League 2025', 'IPL 2025', '2025-03-22', '2025-05-25', 'T20', 'upcoming'),
(2, 'ICC Champions Trophy 2025', 'CT 2025', '2025-02-19', '2025-03-09', 'ODI', 'live'),
(3, 'Test Championship 2025', 'WTC 2025', '2025-01-01', '2025-06-30', 'Test', 'live');

-- Sample Teams
INSERT OR IGNORE INTO teams (id, name, short_name, country, team_type) VALUES
(1, 'India', 'IND', 'India', 'international'),
(2, 'Australia', 'AUS', 'Australia', 'international'),
(3, 'England', 'ENG', 'England', 'international'),
(4, 'Pakistan', 'PAK', 'Pakistan', 'international'),
(5, 'South Africa', 'SA', 'South Africa', 'international'),
(6, 'New Zealand', 'NZ', 'New Zealand', 'international'),
(7, 'West Indies', 'WI', 'West Indies', 'international'),
(8, 'Bangladesh', 'BAN', 'Bangladesh', 'international');

-- Sample Players - India
INSERT OR IGNORE INTO players (id, team_id, name, jersey_number, role, batting_style, bowling_style, nationality, matches_played, runs_scored, wickets_taken, batting_average, centuries, fifties) VALUES
(1, 1, 'Rohit Sharma', 45, 'batsman', 'Right Handed', 'Right Arm Off Break', 'Indian', 248, 10109, 15, 48.60, 31, 49),
(2, 1, 'Virat Kohli', 18, 'batsman', 'Right Handed', 'Right Arm Medium', 'Indian', 295, 13906, 4, 57.32, 50, 72),
(3, 1, 'Shubman Gill', 77, 'batsman', 'Right Handed', 'Right Arm Off Break', 'Indian', 67, 3102, 0, 51.70, 8, 19),
(4, 1, 'Hardik Pandya', 33, 'allrounder', 'Right Handed', 'Right Arm Fast Medium', 'Indian', 134, 2388, 116, 35.42, 0, 15),
(5, 1, 'Jasprit Bumrah', 93, 'bowler', 'Right Handed', 'Right Arm Fast', 'Indian', 186, 212, 374, 5.56, 0, 0),
(6, 1, 'Ravindra Jadeja', 8, 'allrounder', 'Left Handed', 'Left Arm Orthodox', 'Indian', 196, 3428, 245, 36.68, 3, 18),
(7, 1, 'KL Rahul', 1, 'wicketkeeper', 'Right Handed', 'Right Arm Off Break', 'Indian', 151, 5440, 0, 47.74, 13, 33),
(8, 1, 'Mohammed Shami', 11, 'bowler', 'Right Handed', 'Right Arm Fast Medium', 'Indian', 128, 156, 229, 10.40, 0, 0);

-- Sample Players - Australia
INSERT OR IGNORE INTO players (id, team_id, name, jersey_number, role, batting_style, bowling_style, nationality, matches_played, runs_scored, wickets_taken, batting_average, centuries, fifties) VALUES
(9, 2, 'Pat Cummins', 30, 'bowler', 'Right Handed', 'Right Arm Fast', 'Australian', 138, 1356, 282, 16.90, 0, 1),
(10, 2, 'Steve Smith', 49, 'batsman', 'Right Handed', 'Right Arm Leg Break', 'Australian', 251, 12226, 24, 58.50, 38, 57),
(11, 2, 'David Warner', 31, 'batsman', 'Left Handed', 'Right Arm Off Break', 'Australian', 235, 9979, 1, 44.59, 18, 53),
(12, 2, 'Mitchell Starc', 56, 'bowler', 'Left Handed', 'Left Arm Fast', 'Australian', 171, 1238, 383, 12.10, 0, 2);

-- Sample Matches
INSERT OR IGNORE INTO matches (id, tournament_id, team1_id, team2_id, format, venue, match_date, match_time, status, toss_winner_id, toss_decision, result_description, match_number, series, current_innings) VALUES
(1, 2, 1, 2, 'ODI', 'Dubai International Cricket Stadium', '2025-02-22', '14:00', 'live', 2, 'bat', NULL, 1, 'ICC Champions Trophy 2025', 2),
(2, 2, 3, 4, 'ODI', 'National Stadium, Karachi', '2025-02-23', '10:00', 'upcoming', NULL, NULL, NULL, 2, 'ICC Champions Trophy 2025', 1),
(3, 2, 5, 6, 'ODI', 'Gaddafi Stadium, Lahore', '2025-02-20', '10:00', 'completed', 5, 'bat', 'South Africa won by 8 wickets', 3, 'ICC Champions Trophy 2025', 2);

-- Sample Innings for live match
INSERT OR IGNORE INTO innings (id, match_id, team_id, innings_number, total_runs, total_wickets, total_overs, extras_wide, extras_noball, extras_bye, extras_legbye, target, current_run_rate) VALUES
(1, 1, 2, 1, 287, 10, 50.0, 8, 3, 2, 4, NULL, 5.74),
(2, 1, 1, 2, 156, 3, 28.4, 4, 1, 0, 2, 288, 5.45);

-- Sample Batting Scorecard for Innings 1 (AUS batting)
INSERT OR IGNORE INTO batting_scorecards (innings_id, match_id, player_id, team_id, batting_position, runs, balls, fours, sixes, strike_rate, dismissal_type, is_out, batting_status) VALUES
(1, 1, 11, 2, 1, 47, 62, 5, 1, 75.80, 'caught', 1, 'dismissed'),
(1, 1, 10, 2, 2, 87, 98, 9, 2, 88.77, 'bowled', 1, 'dismissed'),
(1, 1, 9, 2, 3, 22, 31, 1, 0, 70.96, 'lbw', 1, 'dismissed'),
(1, 1, 12, 2, 4, 3, 8, 0, 0, 37.50, 'caught', 1, 'dismissed');

-- Sample Batting Scorecard for Innings 2 (IND batting)
INSERT OR IGNORE INTO batting_scorecards (innings_id, match_id, player_id, team_id, batting_position, runs, balls, fours, sixes, strike_rate, dismissal_type, is_out, batting_status) VALUES
(2, 1, 1, 1, 1, 45, 52, 6, 1, 86.53, 'caught', 1, 'dismissed'),
(2, 1, 3, 1, 2, 38, 41, 4, 2, 92.68, 'bowled', 1, 'dismissed'),
(2, 1, 2, 1, 3, 18, 24, 2, 0, 75.00, 'lbw', 1, 'dismissed'),
(2, 1, 7, 1, 4, 42, 38, 3, 2, 110.52, 'not out', 0, 'batting'),
(2, 1, 4, 1, 5, 11, 14, 1, 0, 78.57, 'not out', 0, 'batting');

-- Sample Bowling Scorecard for Innings 2
INSERT OR IGNORE INTO bowling_scorecards (innings_id, match_id, player_id, team_id, overs, maidens, runs, wickets, economy, wides, no_balls) VALUES
(2, 1, 9, 2, 8.0, 1, 38, 2, 4.75, 2, 0),
(2, 1, 12, 2, 7.0, 0, 32, 1, 4.57, 1, 0),
(2, 1, 10, 2, 6.4, 0, 42, 0, 6.30, 1, 1),
(2, 1, 11, 2, 7.0, 1, 28, 0, 4.00, 0, 0);

-- Sample Ball Commentary
INSERT OR IGNORE INTO ball_commentary (match_id, innings_id, over_number, ball_number, bowler_id, batsman_id, runs_off_bat, extras, extra_type, is_wicket, wicket_type, commentary, total_runs_after, total_wickets_after) VALUES
(1, 2, 28, 1, 9, 2, 4, 0, NULL, 0, NULL, '28.1: Fuller length delivery on off stump, Kohli drives through covers - FOUR!', 152, 3),
(1, 2, 28, 2, 9, 2, 0, 0, NULL, 0, NULL, '28.2: Back of a length, on leg stump, Kohli clips to mid-wicket, one run taken', 153, 3),
(1, 2, 28, 3, 9, 7, 6, 0, NULL, 0, NULL, '28.3: Short pitch delivery, KL Rahul pulls over mid-wicket - MAXIMUM! SIX!', 159, 3),
(1, 2, 28, 4, 9, 7, 0, 1, 'wide', 0, NULL, '28.4: Wide down the leg side, 1 wide added', 160, 3),
(1, 2, 28, 5, 9, 7, 2, 0, NULL, 0, NULL, '28.5: Good length ball, driven to long on, 2 runs', 162, 3),
(1, 2, 28, 6, 9, 7, 1, 0, NULL, 0, NULL, '28.6: Yorker on middle stump, pushed to mid-off for a single', 163, 3);

-- Sample Fall of Wickets
INSERT OR IGNORE INTO fall_of_wickets (innings_id, match_id, player_id, wicket_number, runs_at_fall, overs_at_fall) VALUES
(2, 1, 1, 1, 78, 14.3),
(2, 1, 3, 2, 112, 19.5),
(2, 1, 2, 3, 134, 23.2);

-- Match State for Live Match
INSERT OR IGNORE INTO match_state (match_id, striker_id, non_striker_id, current_bowler_id, balls_in_current_over, partnership_runs, partnership_balls) VALUES
(1, 7, 4, 9, 0, 53, 52);

-- Points Table for ICC CT 2025
INSERT OR IGNORE INTO points_table (tournament_id, team_id, matches_played, wins, losses, ties, no_results, points, net_run_rate) VALUES
(2, 1, 1, 1, 0, 0, 0, 2, 1.245),
(2, 2, 1, 0, 1, 0, 0, 0, -1.245),
(2, 3, 0, 0, 0, 0, 0, 0, 0.000),
(2, 4, 0, 0, 0, 0, 0, 0, 0.000),
(2, 5, 1, 1, 0, 0, 0, 2, 2.100),
(2, 6, 1, 0, 1, 0, 0, 0, -2.100);
