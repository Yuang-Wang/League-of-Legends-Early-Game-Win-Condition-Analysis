# League of Legends Early Game Win Condition Analysis

## Project Overview

This project analyzes how early-game advantages in League of Legends are associated with match outcomes. Using approximately 10,000 ranked match records, I examined whether 10-minute gold difference, kill difference, and objective control are related to blue-side win rate.

## Tools Used

- Excel
- Pivot Tables
- Data Visualization
- Exploratory Data Analysis

## Dataset

The dataset contains early-game statistics from ranked League of Legends matches, including kills, deaths, gold, experience, dragons, heralds, and match outcome.

Target variable:

- `blueWins`: whether the blue team won the match

Key variables analyzed:

- `blueGoldDiff`
- `Kill_Diff`
- `blueEliteMonsters`
- `blueDragons`
- `blueHeralds`

## Analysis Questions

1. How does gold difference at 10 minutes relate to win rate?
2. How does kill difference at 10 minutes relate to win rate?
3. Does early objective control relate to higher win rate?
4. Which early-game advantages are most strongly associated with winning?

## Key Findings

- Teams with a 2,000+ gold lead at 10 minutes had an 87.0% win rate.
- Teams ahead by 5+ kills at 10 minutes had an 87.1% win rate.
- Teams that secured two early elite monsters had a 73.5% win rate.
- Early economy, combat, and objective control were strongly associated with winning.

## Dashboard

The Excel dashboard visualizes the relationship between early-game advantages and blue-side win rate.

Main charts:

- Gold Difference vs Blue Win Rate
- Kill Difference vs Blue Win Rate
- Elite Monsters vs Blue Win Rate

## Conclusion

The analysis shows that early-game advantages are strongly associated with winning in League of Legends. Gold difference and kill difference showed especially strong relationships with match outcome, with both 2,000+ gold leads and 5+ kill leads corresponding to win rates above 87%.

Objective control was also associated with higher win rate, though it may reflect an existing early-game advantage rather than directly causing a win.
