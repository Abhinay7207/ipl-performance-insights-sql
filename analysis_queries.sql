USE ipl_analytics;

-- 1. Top 5 run scorers overall
SELECT 
    p.player_name,
    SUM(pms.runs_scored) AS total_runs
FROM player_match_stats pms
JOIN players p ON p.player_id = pms.player_id
GROUP BY p.player_id
ORDER BY total_runs DESC
LIMIT 5;

-- 2. Strike rate of batsmen (min 100 balls)
SELECT
    p.player_name,
    SUM(pms.runs_scored) AS runs,
    SUM(pms.balls_faced) AS balls,
    ROUND(SUM(pms.runs_scored) * 100.0 / NULLIF(SUM(pms.balls_faced),0), 2) AS strike_rate
FROM player_match_stats pms
JOIN players p ON p.player_id = pms.player_id
GROUP BY p.player_id
HAVING balls >= 100
ORDER BY strike_rate DESC;

-- 3. Venue-wise average total runs per match (batting team totals)
SELECT
    v.venue_name,
    COUNT(DISTINCT m.match_id) AS matches_played,
    SUM(pms.runs_scored) / COUNT(DISTINCT m.match_id) AS avg_runs_per_match
FROM player_match_stats pms
JOIN matches m ON m.match_id = pms.match_id
JOIN venues v ON v.venue_id = m.venue_id
GROUP BY v.venue_id
ORDER BY avg_runs_per_match DESC;

-- 4. Toss winner vs match winner stats
SELECT
    t.team_name,
    COUNT(*) AS toss_wins,
    SUM(CASE WHEN m.toss_winner_id = m.winner_team_id THEN 1 ELSE 0 END) AS won_after_winning_toss
FROM matches m
JOIN teams t ON t.team_id = m.toss_winner_id
GROUP BY t.team_id
ORDER BY toss_wins DESC;

-- 5. Most impactful all-rounders (simple metric: runs + 20*wickets)
SELECT
    p.player_name,
    SUM(pms.runs_scored) AS total_runs,
    SUM(pms.wickets) AS total_wickets,
    (SUM(pms.runs_scored) + 20 * SUM(pms.wickets)) AS impact_score
FROM player_match_stats pms
JOIN players p ON p.player_id = pms.player_id
WHERE p.role = 'All-Rounder'
GROUP BY p.player_id
ORDER BY impact_score DESC;

-- 6. Team performance by season
SELECT
    m.season,
    t.team_name,
    COUNT(*) AS matches_played,
    SUM(CASE WHEN m.winner_team_id = t.team_id THEN 1 ELSE 0 END) AS wins
FROM matches m
JOIN teams t ON t.team_id IN (m.team1_id, m.team2_id)
GROUP BY m.season, t.team_id
ORDER BY m.season, wins DESC;
