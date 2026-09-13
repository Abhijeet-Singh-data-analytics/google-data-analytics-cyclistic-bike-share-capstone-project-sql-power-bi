-- 2 - Data Manipulation & Transformation Stage --



SELECT * 
FROM public."2025_Trips_Combined_Data"
WHERE start_station_name IS NOT NULL 
OR end_station_name IS NOT NULL; 



-- Total count of rows Before cleaning - 5590832 rows -- 
SELECT COUNT(*) as total_count_of_rows_before_cleaning
FROM public."2025_Trips_Combined_Data";





-- Cleaning all the Missing, Blanks & Null Values -- DELETED - 1863006 rows --

DELETE FROM public."2025_Trips_Combined_Data" 
WHERE 
	TRIM(Start_station_name) = '' OR start_station_name IS NULL
	OR TRIM(Start_station_id) = '' OR Start_station_id IS NULL
	OR TRIM(end_station_name) = '' OR end_station_name IS NULL
	OR TRIM(end_station_id) = '' OR end_station_id IS NULL
	OR end_lat IS NULL
	OR end_lng IS NULL;




-- Count of Rows After Cleaning -- Rows = 3727826 rows

SELECT COUNT(*) as total_count_of_rows_after_cleaning
FROM public."2025_Trips_Combined_Data";





-- Cleaned table as a result after removing all null values, missing & blank rows --

SELECT
    SUM(CASE WHEN ride_id IS NULL OR TRIM(ride_id) = '' THEN 1 ELSE 0 END) AS cleaned_ride_id,
    SUM(CASE WHEN rideable_type IS NULL OR TRIM(rideable_type) = '' THEN 1 ELSE 0 END) AS cleaned_rideable_type,
    SUM(CASE WHEN started_at IS NULL THEN 1 ELSE 0 END) AS cleaned_started_at,
    SUM(CASE WHEN ended_at IS NULL THEN 1 ELSE 0 END) AS cleaned_ended_at,
    SUM(CASE WHEN start_station_name IS NULL OR TRIM(start_station_name) = '' THEN 1 ELSE 0 END) AS cleaned_start_station_name,
    SUM(CASE WHEN start_station_id IS NULL OR TRIM(start_station_id) = '' THEN 1 ELSE 0 END) AS cleaned_start_station_id,
    SUM(CASE WHEN end_station_name IS NULL OR TRIM(end_station_name) = '' THEN 1 ELSE 0 END) AS cleaned_end_station_name,
    SUM(CASE WHEN end_station_id IS NULL OR TRIM(end_station_id) = '' THEN 1 ELSE 0 END) AS cleaned_end_station_id,
    SUM(CASE WHEN start_lat IS NULL THEN 1 ELSE 0 END) AS cleaned_start_latitude,
    SUM(CASE WHEN start_lng IS NULL THEN 1 ELSE 0 END) AS cleaned_start_longitude,
    SUM(CASE WHEN end_lat IS NULL THEN 1 ELSE 0 END) AS cleaned_end_latitude,
    SUM(CASE WHEN end_lng IS NULL THEN 1 ELSE 0 END) AS cleaned_end_longitude,
    SUM(CASE WHEN member_casual IS NULL OR TRIM(member_casual) = '' THEN 1 ELSE 0 END) AS cleaned_member_type
FROM public."2025_Trips_Combined_Data";






-- CLEANING OUTLIERS from TRAVEL TIME DATA -- 


-- Result of rows where time duration is more than 24 hours & less than 1 minute -- 31330 Rows

SELECT COUNT(*) as Rows_with_outliers_data
FROM public."2025_Trips_Combined_Data"
WHERE 
	EXTRACT(EPOCH FROM(ended_at - started_at))> 86400   --- Greater than 24 Hours
	OR EXTRACT(EPOCH FROM(ended_at - started_at))< 60;        --- Less Than 1 minute




-- Results After Deleting rows where time duration is more than 24 hours & less than 1 minute --

DELETE FROM  public."2025_Trips_Combined_Data"
WHERE
	EXTRACT(EPOCH FROM (ended_At - started_at)) > 86400
	OR  EXTRACT(EPOCH FROM(ended_at - started_at))< 60; 




-- Count of rows after cleaning -- 3696496 Rows --

SELECT COUNT(*) as Total_rows_After_removing_outliers_and_Null_values
FROM  public."2025_Trips_Combined_Data"








--- DATA TRANSFORMATION ---




-- Adding Ride_length-column


ALTER TABLE public."2025_Trips_Combined_Data"
ADD COLUMN ride_length TIME;


UPDATE public."2025_Trips_Combined_Data"
SET ride_length = (ended_At - started_At);




-- Adding MONTH Column which will return Month name from starting 3 letters-- 


ALTER TABLE public."2025_Trips_Combined_Data"
ADD COLUMN Month_name Varchar(3);


UPDATE public."2025_Trips_Combined_Data"
SET Month_name = To_char(started_at, 'FMMon')





-- Adding Day Of Week Column which will return Weekdays name from starting 3 letters--- 



ALTER TABLE public."2025_Trips_Combined_Data"
ADD COLUMN Day_Of_Week VARCHAR(3);


UPDATE public."2025_Trips_Combined_Data"
SET day_of_week = to_char(started_at, 'FMDy');






-- Adding Hour Of Day Column which will return specific Hour in a day --- 


ALTER TABLE public."2025_Trips_Combined_Data"
ADD COLUMN Hour_in_a_day INT;


UPDATE public."2025_Trips_Combined_Data"
SET hour_in_a_day = Extract(Hour from started_at);











