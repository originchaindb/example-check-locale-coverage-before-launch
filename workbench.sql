-- Check locale coverage before launch
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.locales (id TEXT PRIMARY KEY, article TEXT, language TEXT);

INSERT INTO unishop.locales VALUES ('A', 'News', 'en'), ('B', 'News', 'de'), ('C', 'News', 'es'), ('D', 'Help', 'en'), ('E', 'Help', 'es');

SELECT article, COUNT(DISTINCT language) AS translations
FROM unishop.locales
GROUP BY article
ORDER BY article;

SELECT article
FROM unishop.locales
GROUP BY article HAVING COUNT(DISTINCT language) < 3;
