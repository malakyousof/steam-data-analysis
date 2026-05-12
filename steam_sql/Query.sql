-- Delete orphaned records from all bridge tables
DELETE FROM bridge_developer
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_publisher
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_category
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_genre
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_tag
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_supported_language
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM bridge_audio_language
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);

DELETE FROM dim_date
WHERE game_id NOT IN (SELECT `Game id` FROM games_cleaned);