.headers on
.mode box

SELECT COUNT(*) AS total_rows, COUNT(DISTINCT geolocation_zip_code_prefix) AS distinct_zip_code
FROM geolocation;

SELECT COUNT(*) AS blank_rows
FROM geolocation
WHERE geolocation_zip_code_prefix = ''
   OR geolocation_lat = ''
   OR geolocation_lng = '';