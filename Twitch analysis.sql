Select * From streamers2024;
Select most_streamed_game, Count(*) As 'frequency'
from streamers2024 group by  most_streamed_game 
order by frequency Desc Limit 10;
Select spoken_language, Count(*) As 'frequency'
from streamers2024 group by  spoken_language 
order by frequency Desc;
Select Stream_type, Count(*) As 'frequency'
from streamers2024 group by  Stream_type 
order by frequency Desc;
Select most_active_day, Count(*) As 'frequency'
from streamers2024 group by  most_active_day 
order by frequency Desc;
Select Streamers_name, total_time_streamed 
from streamers2024 order by total_time_streamed desc 
Limit 5;
SELECT 
    CASE 
        WHEN avg_games_per_stream <= 2 THEN '1. Specialized gamer '
        WHEN avg_games_per_stream > 2 Then '2. Variable gamer '
    END AS gamer_type,
    COUNT(*) AS streamer_count,
    ROUND(AVG(AVG_VIEWERS_PER_STREAM), 0) AS average_viewership
FROM 
    streamers2024
GROUP BY 
    gamer_type
ORDER BY 
    gamer_type;
SELECT 
    CASE 
        WHEN AVERAGE_STREAM_DURATION < 3 THEN '1. Short (< 3 hrs)'
        WHEN AVERAGE_STREAM_DURATION BETWEEN 3 AND 6 THEN '2. Medium (3 - 6 hrs)'
        WHEN AVERAGE_STREAM_DURATION BETWEEN 6 AND 9 THEN '3. Long (6 - 9 hrs)'
        ELSE '4. Marathon (> 9 hrs)'
    END AS stream_category,
    COUNT(*) AS streamer_count,
    ROUND(AVG(AVG_VIEWERS_PER_STREAM), 0) AS average_viewership
FROM 
    streamers2024
GROUP BY 
    stream_category
ORDER BY 
    stream_category;
select second_most_streamed_game, count(*) as 'frequency'
from streamers2024 where most_streamed_game = 'Just Chatting'
group by second_most_streamed_game order by frequency Desc;


