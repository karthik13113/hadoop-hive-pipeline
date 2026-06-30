USE pipeline_db;

-- =====================================================
-- QUERY 1: HTTP Status Code Breakdown
-- =====================================================
SELECT
  status_code,
  COUNT(*) AS request_count
FROM web_logs
GROUP BY status_code
ORDER BY request_count DESC;


-- =====================================================
-- QUERY 2: Top 5 Most Used Endpoints (200 OK)
-- =====================================================
SELECT
  endpoint,
  COUNT(*) AS hits
FROM web_logs
WHERE status_code = 200
GROUP BY endpoint
ORDER BY hits DESC
LIMIT 5;


-- =====================================================
-- QUERY 3: Temperature Analysis by City
-- =====================================================
SELECT
  city,
  AVG(temperature) AS avg_temp,
  MAX(temperature) AS max_temp,
  MIN(temperature) AS min_temp
FROM sensor_readings
GROUP BY city
ORDER BY avg_temp DESC;


-- =====================================================
-- QUERY 4: High Temperature Alerts
-- =====================================================
SELECT
  sensor_id,
  log_time,
  temperature,
  city
FROM sensor_readings
WHERE temperature > 30
ORDER BY temperature DESC;


-- =====================================================
-- QUERY 5: Social Media Activity by City
-- =====================================================
SELECT
  city,
  COUNT(*) AS total_posts
FROM social_posts
GROUP BY city
ORDER BY total_posts DESC;


-- =====================================================
-- QUERY 6: Combined Multi-Source Analysis (HIGH MARKS)
-- =====================================================
SELECT
  w.city,
  COUNT(w.endpoint) AS total_requests,
  AVG(s.temperature) AS avg_temperature,
  COUNT(sp.username) AS social_activity
FROM web_logs w
JOIN sensor_readings s ON w.city = s.city
LEFT JOIN social_posts sp ON w.city = sp.city
GROUP BY w.city
ORDER BY total_requests DESC;