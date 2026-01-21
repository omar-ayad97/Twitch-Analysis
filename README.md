# 🎮 Live Streaming Strategy Analysis (2024)
*Unlocking the "Meta" of Top Tier Content Creation using SQL*

## 📋 Project Overview
This project analyzes a dataset of the **Top 1,000 Live Streamers** to identify key trends, growth strategies, and market inefficiencies. Using **SQL**, I explored questions regarding content types, scheduling, and the relationship between stream duration and viewership.

**Goal:** To define the "Optimal Streamer Profile" based on data, rather than common myths.

## 🗂️ The Data
The dataset (`datasetV2.csv`) contains performance metrics for the top 1,000 streamers, including:
* **Performance:** Average Viewers, Followers Gained, Total Watch Time.
* **Behavior:** Average Stream Duration, Active Days, Games Streamed.
* **Content:** Primary Language, Streamer Type (Personality vs. Esports), Top Games Played.

## 🔎 Key Insights & SQL Analysis

### 1. The "Grind" vs. Quality (Correlation Analysis)
**Question:** Does streaming for longer hours guarantee higher viewership?
**Finding:** There is **no strong correlation (0.08)** between hours streamed and average viewers. The "sweet spot" for high viewership appears to be medium-length streams (3-6 hours).

```sql
SELECT 
    CASE 
        WHEN AVERAGE_STREAM_DURATION < 3 THEN 'Short (< 3 hrs)'
        WHEN AVERAGE_STREAM_DURATION BETWEEN 3 AND 6 THEN 'Medium (3 - 6 hrs)'
        WHEN AVERAGE_STREAM_DURATION BETWEEN 6 AND 9 THEN 'Long (6 - 9 hrs)'
        ELSE 'Marathon (> 9 hrs)'
    END AS stream_category,
    COUNT(*) AS streamer_count,
    ROUND(AVG(AVG_VIEWERS_PER_STREAM), 0) AS average_viewership
FROM streamers2024
GROUP BY stream_category
ORDER BY average_viewership DESC;

### 2. Market Inefficiency: The "Sunday Gap"
**Question:** Are streamers active on the days where audiences are growing the most? Finding: No. There is a massive inefficiency.
Streamer Effort: Peaks on Tuesdays (183 active streamers).
Audience Reward: Follower growth peaks on Sundays (358 streamers had their best growth day).
Strategy: New streamers should target weekends to exploit this gap.
-- Query 1: When are streamers most active? (Effort)
SELECT MOST_ACTIVE_DAY, COUNT(*) as streamers_active 
FROM streamers2024 
GROUP BY MOST_ACTIVE_DAY
ORDER BY streamers_active DESC;

-- Query 2: When do channels actually grow? (Reward)
SELECT DAY_WITH_MOST_FOLLOWERS_GAINED, COUNT(*) as growth_peak 
FROM streamers2024 
GROUP BY DAY_WITH_MOST_FOLLOWERS_GAINED
ORDER BY growth_peak DESC;

### 3. Content Strategy: Specialization vs. Variety
**Question:** Do "Variety Streamers" perform better than "One-Trick Ponies"? Finding: Streamers playing >2 games on average have nearly double the viewership of those playing ≤2.
Analysis: While conventional wisdom says "niche down," the top tier is dominated by personalities who can afford to switch games. Variability is a privilege of the successful.
SELECT 
    CASE 
        WHEN avg_games_per_stream <= 2 THEN '1. Specialized gamer'
        WHEN avg_games_per_stream > 2 Then '2. Variable gamer'
    END AS gamer_type,
    COUNT(*) AS streamer_count,
    ROUND(AVG(AVG_VIEWERS_PER_STREAM), 0) AS average_viewership
FROM streamers2024
GROUP BY gamer_type
ORDER BY gamer_type;

### 4. The "Just Chatting" Pipeline
**Question:** When streamers finish "Just Chatting", what games keep the audience engaged? Finding: The top pivots are GTA V and Minecraft.
Insight: Chatting streamers retain viewers by moving to "Sandbox" games that allow continued conversation, rather than intense competitive shooters which require 100% focus.
select second_most_streamed_game, count(*) as 'frequency'
from streamers2024 where most_streamed_game = 'Just Chatting'
group by second_most_streamed_game order by frequency Desc;

Based on this analysis, a top-tier streamer profile typically looks like this:
Identity: Focuses on "Personality" over "Esports" (16:1 ratio).
Schedule: Exploits the weekend gap (Sunday) rather than grinding mid-week.
Content: Starts with community interaction (Chatting) and transitions to social sandbox games.
Balance: Prioritizes 4-6 hours of high-energy content over 10+ hour marathons.

### Author: [Omar Ayad]  ### Dataset Source: [https://www.kaggle.com/datasets/hibrahimag1/top-1000-twitch-streamers-data-may-2024/data]
