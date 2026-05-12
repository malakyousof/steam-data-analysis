SELECT
    g1.Name        AS game_no_dlc,
    g2.Name        AS game_with_dlc,
    g2.`DLC count` AS dlc_count
FROM games_cleaned g1
         JOIN games_cleaned g2 ON g1.`Game id` < g2.`Game id`
WHERE g1.`Has DLC` = 0
  AND g2.`Has DLC` = 1
LIMIT 50;
-- -----------------------------------------
SELECT
    g1.Name         AS game_1,
    g2.Name         AS game_2,
    c.category_name AS shared_category
FROM games_cleaned g1
         JOIN games_cleaned g2  ON g1.`Game id` < g2.`Game id`
         JOIN bridge_category bc1 ON g1.`Game id` = bc1.game_id
         JOIN bridge_category bc2 ON g2.`Game id` = bc2.game_id
         JOIN dim_category c      ON bc1.category_id = c.category_id
WHERE bc1.category_id = bc2.category_id
LIMIT 50;
-- ---------------------------------------------
SELECT COUNT(*)
FROM bridge_category bc
         JOIN dim_category c ON bc.category_id = c.category_id
WHERE c.category_name = 'Valve Anti-Cheat enabled' and c.category_name = 'Action';
SELECT g.Name, g.`Release date`
FROM games_cleaned g
         JOIN bridge_category bc ON g.`Game id` = bc.game_id
         JOIN dim_category c     ON bc.category_id = c.category_id
WHERE c.category_name = 'Valve Anti-Cheat enabled'
ORDER BY g.Positive DESC
LIMIT 20;
-- ----------------------------------------------------------
DROP TABLE IF EXISTS game_sequels;

CREATE TABLE game_sequels AS
SELECT DISTINCT
    g1.`Game id`        AS game1_id,
    g1.Name             AS game1_name,
    g2.`Game id`        AS game2_id,
    g2.Name             AS game2_name,
    d.developer_name    AS developer,
    p.publisher_name    AS publisher,
    CASE
        WHEN bd1.developer_id = bd2.developer_id
            AND bp1.publisher_id = bp2.publisher_id
            THEN 'Same dev & publisher'
        WHEN bd1.developer_id = bd2.developer_id
            THEN 'Same dev only'
        WHEN bp1.publisher_id = bp2.publisher_id
            THEN 'Same publisher only'
        ELSE 'Different dev & publisher'
        END AS relationship
FROM games_cleaned g1
         JOIN games_cleaned g2     ON g1.`Game id` < g2.`Game id`
         JOIN bridge_developer bd1 ON g1.`Game id` = bd1.game_id
         JOIN bridge_developer bd2 ON g2.`Game id` = bd2.game_id
         JOIN dim_developer d      ON bd1.developer_id = d.developer_id
         JOIN bridge_publisher bp1 ON g1.`Game id` = bp1.game_id
         JOIN bridge_publisher bp2 ON g2.`Game id` = bp2.game_id
         JOIN dim_publisher p      ON bp1.publisher_id = p.publisher_id
         JOIN bridge_tag bt        ON g2.`Game id` = bt.game_id
         JOIN dim_tag t            ON bt.tag_id = t.tag_id
WHERE
    SUBSTRING_INDEX(g1.Name, ' ', 2) = SUBSTRING_INDEX(g2.Name, ' ', 2)
  AND g1.Name != g2.Name
  AND LENGTH(SUBSTRING_INDEX(g1.Name, ' ', 2)) > 5
  AND t.tag_name = 'Sequel'
  -- exclude games where only one has the Sequel tag but names don't really match
  AND (bd1.developer_id = bd2.developer_id OR bp1.publisher_id = bp2.publisher_id)
LIMIT 1000;