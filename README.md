# League of Legends Early Game Win Condition Analysis

## Project Overview

This project analyzes League of Legends high-diamond ranked match data to understand how early-game advantages relate to winning.

The analysis focuses on early-game factors such as gold difference, kill difference, and elite monster control. The goal is to identify which early-game conditions are most strongly associated with match outcomes.

This project was completed using Microsoft Excel and SQL.

## Tools Used

- Microsoft Excel
- SQL
- MySQL / MySQL Workbench
- GitHub

## Dataset

The dataset contains League of Legends ranked match data at the 10-minute mark. Each row represents one match and includes early-game statistics for the blue side and red side.

Key variables used in this analysis include:

- `blueWins`
- `blueGoldDiff`
- `blueKills`
- `redKills`
- `blueDragons`
- `blueHeralds`
- `blueEliteMonsters`
- `blueTowersDestroyed`

## Analysis Questions

This project answers the following questions:

1. What is the overall blue side win rate?
2. How does gold difference affect win rate?
3. How does kill difference affect win rate?
4. Does elite monster control relate to higher win rate?
5. Which early-game factors appear most important for winning?

## Project Files

```text
League-of-Legends-Early-Game-Win-Condition-Analysis/
│
├── data/
│   ├── high_diamond_ranked_10min_cleaned.csv
│   └── raw data.csv
│
├── sql/
│   ├── lol_schema.sql
│   └── lol_exploratory_analysis.sql
│
├── excel/
│   └── lol_early_game_analysis_clean.xlsx
│
├── images/
│   ├── Excel_analysis.png
│   ├── SQL_Gold_difference.png
│   ├── SQL_Kill_difference.png
│   └── SQL_Elite_monsters.png
│
└── README.md
```

## Excel Analysis

Microsoft Excel was used to clean the dataset, create calculated columns, build pivot tables, and visualize the results.

Main Excel steps included:

- Imported and cleaned the match dataset
- Created calculated columns for early-game differences
- Built pivot tables to group matches by gold difference and kill difference
- Calculated blue side win rate for each group
- Created charts to visualize the relationship between early-game advantages and win rate

## SQL Analysis

SQL was used to perform exploratory data analysis and calculate grouped win rates.

Main SQL analysis included:

- Total number of matches
- Overall blue side win rate
- Win rate by gold difference group
- Win rate by kill difference group
- Win rate by elite monster control

Example SQL query:

```sql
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
    END;
```

## Visualizations

### Excel Analysis

![Excel Analysis](images/Excel_analysis.png)

### SQL Gold Difference Result

![SQL Gold Difference](images/SQL_Gold_difference.png)

### SQL Kill Difference Result

![SQL Kill Difference](images/SQL_Kill_difference.png)

### SQL Elite Monsters Result

![SQL Elite Monsters](images/SQL_Elite_monsters.png)

## Key Findings

- Gold difference showed a strong relationship with win rate.
- Teams with a positive gold difference at 10 minutes had a higher chance of winning.
- Larger gold leads were associated with higher win rates.
- Kill difference also showed a clear relationship with match outcome.
- Elite monster control appeared to be related to stronger early-game advantages.
- Early-game advantages in gold, kills, and objectives were all important indicators of winning.

## Conclusion

This project shows that early-game performance is strongly associated with winning in League of Legends. Gold difference, kill difference, and elite monster control are useful indicators for evaluating early-game win conditions.

Through this project, I practiced using Excel for pivot tables and visualizations, and SQL for exploratory data analysis and grouped win rate calculations.

## Skills Demonstrated

- Data cleaning
- Exploratory data analysis
- Pivot tables
- Data visualization
- SQL querying
- Grouped aggregation
- Win rate analysis
- GitHub project organization
