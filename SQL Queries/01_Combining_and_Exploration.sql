-- 1 - Cleaning & Data Exploration Stage --



-- Combining all 12 months Cyclistic Trips Data --

CREATE TABLE IF NOT EXISTS "2025_Trips_Combined_Data" AS
select * 
from public.trips_2024_12
Union All
select * 
from public.trips_2025_01
Union All
select * 
from public.trips_2025_02
Union All
select * 
from public.trips_2025_03
Union All
select * 
from public.trips_2025_04
Union All
select * 
from public.trips_2025_05
Union All
select * 
from public.trips_2025_06
Union All
select * 
from public.trips_2025_07
Union All
select * 
from public.trips_2025_08
Union All
select * 
from public.trips_2025_09
Union All
select * 
from public.trips_2025_10
Union All
select * 
from public.trips_2025_11;




--- Checking newly created combined table  ---- 

select * 
from public."2025_Trips_Combined_Data"





-- checking data type -- 



SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = '2025_Trips_Combined_Data';




SELECT 
    column_name,
    data_type,
    character_maximum_length,
    numeric_precision,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name  = '2025_Trips_Combined_Data';





-- Total Count of Rows (Null and Non Null Values) --

select count(*)
from public."2025_Trips_Combined_Data";






-- CHECKING NULL VALUES -- 
SELECT COUNT(*) - COUNT(ride_id) ride_id,
 COUNT(*) - COUNT(rideable_type) rideable_type,
 COUNT(*) - COUNT(started_at) started_at,
 COUNT(*) - COUNT(ended_at) ended_at,
 COUNT(*) - COUNT(start_station_name) start_station_name,
 COUNT(*) - COUNT(start_station_id) start_station_id,
 COUNT(*) - COUNT(end_station_name) end_station_name,
 COUNT(*) - COUNT(end_station_id) end_station_id,
 COUNT(*) - COUNT(start_lat) start_lat,
 COUNT(*) - COUNT(start_lng) start_lng,
 COUNT(*) - COUNT(end_lat) end_lat,
 COUNT(*) - COUNT(end_lng) end_lng,
 COUNT(*) - COUNT(member_casual) member_casual
FROM public."2025_Trips_Combined_Data";







-- CHECKING NULL + BLANK VALUES --
SELECT
    SUM(CASE WHEN ride_id IS NULL OR TRIM(ride_id) = '' THEN 1 ELSE 0 END)AS null_ride_id,
    SUM(CASE WHEN rideable_type IS NULL OR TRIM(rideable_type) = '' THEN 1 ELSE 0 END) AS null_rideable_type,
    SUM(CASE WHEN started_at IS NULL THEN 1 ELSE 0 END)  AS null_started_at,
    SUM(CASE WHEN ended_at IS NULL THEN 1 ELSE 0 END)  AS null_ended_at,
    SUM(CASE WHEN start_station_name IS NULL OR TRIM(start_station_name) = '' THEN 1 ELSE 0 END) AS null_start_station_name,
    SUM(CASE WHEN start_station_id IS NULL OR TRIM(start_station_id) = '' THEN 1 ELSE 0 END) AS null_start_station_id,
    SUM(CASE WHEN end_station_name IS NULL OR TRIM(end_station_name) = '' THEN 1 ELSE 0 END) AS null_end_station_name,
    SUM(CASE WHEN end_station_id IS NULL OR TRIM(end_station_id) = '' THEN 1 ELSE 0 END) AS null_end_station_id,
    SUM(CASE WHEN start_lat IS NULL THEN 1 ELSE 0 END)  AS null_start_lat,
    SUM(CASE WHEN start_lng IS NULL THEN 1 ELSE 0 END) AS null_start_lng,
    SUM(CASE WHEN end_lat IS NULL THEN 1 ELSE 0 END) AS null_end_lat,
    SUM(CASE WHEN end_lng IS NULL THEN 1 ELSE 0 END) AS null_end_lng,
    SUM(CASE WHEN member_casual IS NULL OR TRIM(member_casual) = '' THEN 1 ELSE 0 END) AS null_member_casual
FROM public."2025_Trips_Combined_Data";





-- CHECKING DUPLICATE VALUES -- NO DUPLICATE VALUES HENCE, ZERO ROW AS A RESULT --

SELECT ride_id, COUNT(*) AS count_of_total_ride_id
FROM public."2025_Trips_Combined_Data"
GROUP BY ride_id
HAVING COUNT(*) > 1;






-- Checking the Length of Ride_id --

SELECT LENGTH(ride_id) AS length_ride_id, 
COUNT(ride_id) AS no_of_rows
FROM public."2025_Trips_Combined_Data"
GROUP BY LENGTH(ride_id);




-- Checking Different types of ride_type WITH Members Type and their count -- 


SELECT rideable_type, member_casual, 
COUNT(rideable_type) as Total_counts_rides
FROM public."2025_Trips_Combined_Data"
GROUP BY rideable_type, member_Casual;






-- DETECTING OUTLIERS from TRAVEL TIME DATA -- 


-- Sample TIME DURATION DATA --

SELECT started_At, ended_At, (ended_At - started_At) as ride_length
FROM public."2025_Trips_Combined_Data"
Order BY ride_length DESC
LIMIT 1000;




-- -- Results OF TOTAL ROWS OF MORE THAN 24 HOURS --

SELECT started_At, ended_At, (ended_At - started_At) as ride_length
FROM public."2025_Trips_Combined_Data"
WHERE (
EXTRACT(DAY FROM(ended_At - started_At)) * 24 * 60
+ EXTRACT(HOUR FROM(ended_At - started_At))* 60
+ EXTRACT(MINUTE FROM(ended_At - started_At))
+ EXTRACT(SECOND FROM(ended_At - started_At))/ 60 ) >= 1440
Order BY ride_length DESC;





-- COUNT OF TOTAL ROWS MORE THAN 24 HOURS -- 5601 ROWS

SELECT COUNT(*) FROM public."2025_Trips_Combined_Data"
WHERE (
  EXTRACT(DAY FROM (ended_at - started_at)) * 24 * 60
  + EXTRACT(HOUR FROM (ended_at - started_at)) * 60
  + EXTRACT(MINUTE FROM (ended_at - started_at))
  + EXTRACT(SECOND FROM (ended_at - started_at)) / 60
) >= 1440;





-- CHECKING TOTAL ROWS LESS THAN 1 MINUTE --

SELECT started_At, ended_At, (ended_At - started_At) as ride_length 
FROM public."2025_Trips_Combined_Data"
WHERE (
EXTRACT(DAY FROM(ended_At - started_At)) * 24 * 60
+ EXTRACT(HOUR FROM(ended_At - started_At))* 60
+ EXTRACT(MINUTE FROM(ended_At - started_At))
+ EXTRACT(SECOND FROM(ended_At - started_At))/ 60 ) < 1
Order BY ride_length DESC;






-- COUNT OF TOTAL ROWS LESS THAN 1 MINUTE -- 146787 rows

SELECT COUNT(*) FROM public."2025_Trips_Combined_Data"
WHERE (
  EXTRACT(DAY FROM (ended_at - started_at)) * 24 * 60
  + EXTRACT(HOUR FROM (ended_at - started_at)) * 60
  + EXTRACT(MINUTE FROM (ended_at - started_at))
  + EXTRACT(SECOND FROM (ended_at - started_at)) / 60
) <= 1;





-- Extracting day of week & Total count of rides from Started_At column --

SELECT 
    TO_CHAR(started_at, 'Day') AS day_name,
    COUNT(*) AS total_rides,
    EXTRACT(DOW FROM started_at) AS dow
FROM public."2025_Trips_Combined_Data"
GROUP BY day_name, dow
ORDER BY DOW;



	
-- Count of Rider_id where start station ID, station names is missing = 1186938 rows -- 

SELECT COUNT(ride_id) as Null_Start_station
FROM public."2025_Trips_Combined_Data"
WHERE 
Start_station_name IS NULL 
OR TRIM(Start_station_name)= '' 
OR Start_station_id IS NULL;




-- Count of Rider_id where endstation ID, station names is missing = 1244036 rows --

SELECT COUNT(ride_id) as null_end_station
FROM public."2025_Trips_Combined_Data"
WHERE 
end_station_name IS NULL 
OR TRIM(end_station_name)= '' 
OR end_station_id IS NULL;





-- Count of Ride_id where end_lat, end_long is missing = 5544 rows -- 

SELECT COUNT(ride_id) as null_end_station_lat_long
FROM public."2025_Trips_Combined_Data"
WHERE
end_lat IS NULL
OR end_lng IS NULL;


