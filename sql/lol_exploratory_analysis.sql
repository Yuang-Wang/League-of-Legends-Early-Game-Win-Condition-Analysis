-- 02_exploratory_analysis.sql
-- First SQL analysis questions for the project.

-- 1. Total games and blue side win rate
SELECT
    COUNT(*) AS total_games,
    AVG(blueWins) AS blue_win_rate
FROM lol_matches;


-- 2. Win rate by gold difference group
SELECT
    CASE
        WHEN blueGoldDiff < -2000 THEN 'Down 2000+'
        WHEN blueGoldDiff >= -2000 AND blueGoldDiff < -1000 THEN 'Down 1000-2000'
        WHEN blueGoldDiff >= -1000 AND blueGoldDiff <= 1000 THEN 'Even'
        WHEN blueGoldDiff > 1000 AND blueGoldDiff <= 2000 THEN 'Up 1000-2000'
        ELSE 'Up 2000+'
    END AS gold_diff_group,
    COUNT(*) AS games,
    ROUND(AVG(blueWins), 3) AS blue_win_rate
FROM lol_matches
GROUP BY
    CASE
        WHEN blueGoldDiff < -2000 THEN 'Down 2000+'
        WHEN blueGoldDiff >= -2000 AND blueGoldDiff < -1000 THEN 'Down 1000-2000'
        WHEN blueGoldDiff >= -1000 AND blueGoldDiff <= 1000 THEN 'Even'
        WHEN blueGoldDiff > 1000 AND blueGoldDiff <= 2000 THEN 'Up 1000-2000'
        ELSE 'Up 2000+'
    END
ORDER BY blue_win_rate DESC;


-- 3. Win rate by kill difference group
SELECT
    CASE
        WHEN blueKills - redKills <= -5 THEN 'Down 5+ kills'
        WHEN blueKills - redKills BETWEEN -4 AND -2 THEN 'Down 2-4 kills'
        WHEN blueKills - redKills BETWEEN -1 AND 1 THEN 'Even kills'
        WHEN blueKills - redKills BETWEEN 2 AND 4 THEN 'Up 2-4 kills'
        ELSE 'Up 5+ kills'
    END AS kill_diff_group,
    COUNT(*) AS games,
    ROUND(AVG(blueWins), 3) AS blue_win_rate
FROM lol_matches
GROUP BY
    CASE
        WHEN blueKills - redKills <= -5 THEN 'Down 5+ kills'
        WHEN blueKills - redKills BETWEEN -4 AND -2 THEN 'Down 2-4 kills'
        WHEN blueKills - redKills BETWEEN -1 AND 1 THEN 'Even kills'
        WHEN blueKills - redKills BETWEEN 2 AND 4 THEN 'Up 2-4 kills'
        ELSE 'Up 5+ kills'
    END
ORDER BY blue_win_rate DESC;


-- 4. Dragon control and win rate
SELECT
    blueDragons,
    COUNT(*) AS games,
    ROUND(AVG(blueWins), 3) AS blue_win_rate
FROM lol_matches
GROUP BY blueDragons
ORDER BY blueDragons;


-- 5. Herald control and win rate
SELECT
    blueHeralds,
    COUNT(*) AS games,
    ROUND(AVG(blueWins), 3) AS blue_win_rate
FROM lol_matches
GROUP BY blueHeralds
ORDER BY blueHeralds;


-- 6. Vision control proxy
SELECT
    CASE
        WHEN blueWardsPlaced - redWardsPlaced <= -10 THEN 'Much lower vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN -9 AND -3 THEN 'Lower vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN -2 AND 2 THEN 'Similar vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN 3 AND 9 THEN 'Higher vision'
        ELSE 'Much higher vision'
    END AS vision_diff_group,
    COUNT(*) AS games,
    ROUND(AVG(blueWins), 3) AS blue_win_rate
FROM lol_matches
GROUP BY
    CASE
        WHEN blueWardsPlaced - redWardsPlaced <= -10 THEN 'Much lower vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN -9 AND -3 THEN 'Lower vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN -2 AND 2 THEN 'Similar vision'
        WHEN blueWardsPlaced - redWardsPlaced BETWEEN 3 AND 9 THEN 'Higher vision'
        ELSE 'Much higher vision'
    END
ORDER BY blue_win_rate DESC;
