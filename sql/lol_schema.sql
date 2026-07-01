-- 01_schema.sql
-- Create table for League of Legends early-game match data.
-- Adjust data types if your SQL engine requires changes.

CREATE TABLE lol_matches (
    gameId BIGINT,
    blueWins INT,

    blueWardsPlaced INT,
    blueWardsDestroyed INT,
    blueFirstBlood INT,
    blueKills INT,
    blueDeaths INT,
    blueAssists INT,
    blueEliteMonsters INT,
    blueDragons INT,
    blueHeralds INT,
    blueTowersDestroyed INT,
    blueTotalGold INT,
    blueAvgLevel DECIMAL(5,2),
    blueTotalExperience INT,
    blueTotalMinionsKilled INT,
    blueTotalJungleMinionsKilled INT,
    blueGoldDiff INT,
    blueExperienceDiff INT,
    blueCSPerMin DECIMAL(5,2),
    blueGoldPerMin DECIMAL(7,2),

    redWardsPlaced INT,
    redWardsDestroyed INT,
    redFirstBlood INT,
    redKills INT,
    redDeaths INT,
    redAssists INT,
    redEliteMonsters INT,
    redDragons INT,
    redHeralds INT,
    redTowersDestroyed INT,
    redTotalGold INT,
    redAvgLevel DECIMAL(5,2),
    redTotalExperience INT,
    redTotalMinionsKilled INT,
    redTotalJungleMinionsKilled INT,
    redGoldDiff INT,
    redExperienceDiff INT,
    redCSPerMin DECIMAL(5,2),
    redGoldPerMin DECIMAL(7,2)
);
