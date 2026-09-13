-- DATA ANALYSIS --



-- MEAN RIDE LENGTH IN MINUTES -- 

SELECT EXTRACT(EPOCH FROM(AVG(ride_length))/60) as avg_ride_length_in_minutes
FROM public."2025_Trips_Combined_Data";


-- MAX RIDE LENGTH IN MINUTES --

SELECT EXTRACT(EPOCH FROM(MAX(ride_length))/60) as max_ride_length_in_minutes
FROM public."2025_Trips_Combined_Data";



-- MODE OF DAY OF WEEK - 

SELECT day_of_week, Count(ride_id) as Highest_rides_in_a_day
FROM public."2025_Trips_Combined_Data"
GROUP BY day_of_week
ORDER BY Highest_rides_in_a_day DESC
LIMIT 1;






-- Count of Bikes rides per Bike types -- 

SELECT COUNT(ride_id) as Bike_types_per_user,
rideable_type
FROM public."2025_Trips_Combined_Data"
GROUP BY rideable_type;





-- Monthly Ride Trends per user type  -- 

SELECT COUNT(ride_id) as User_type_bike_rides_per_month, 
month_name, member_Casual
FROM public."2025_Trips_Combined_Data"
GROUP BY month_name,member_casual
ORDER BY User_type_bike_rides_per_month DESC;




-- Weekly Ride trends per user type -- 


SELECT COUNT(ride_id) as User_type_bike_rides_per_week, 
day_of_week, member_Casual
FROM public."2025_Trips_Combined_Data"
GROUP BY day_of_week,member_casual
ORDER BY User_type_bike_rides_per_week DESC;



-- Hourly Ride trends per user type -- 

SELECT COUNT(ride_id) as User_type_bike_rides_per_hour, 
hour_in_a_day, member_Casual
FROM public."2025_Trips_Combined_Data"
GROUP BY hour_in_a_Day,member_casual;






-- Members Vs. Casual Comparison --

SELECT COUNT(ride_id) as Bike_types_per_user, member_casual
FROM public."2025_Trips_Combined_Data"
GROUP BY member_casual;





-- Average ride duration by Rider type per month --

SELECT EXTRACT(EPOCH FROM(AVG(ride_length))/60) as average_ride_length_per_month, member_Casual, month_name
FROM public."2025_Trips_Combined_Data"
GROUP BY member_Casual, month_name;



-- Average ride duration by Rider type per week --

SELECT EXTRACT(EPOCH FROM(AVG(ride_length))/60) as average_ride_length_per_week, member_Casual, day_of_week
FROM public."2025_Trips_Combined_Data"
GROUP BY member_Casual, day_of_week;





-- Average ride duration by Rider type per hour --

SELECT EXTRACT (EPOCH FROM(AVG(ride_length))/60) as average_ride_length_per_hour, member_Casual, hour_in_a_day
FROM public."2025_Trips_Combined_Data"
GROUP BY member_Casual, hour_in_a_day;




--- Popular Starting Stations by User Types ---

SELECT AVG(start_lat), AVG(Start_lng), start_station_name, Count(Ride_id) as count_of_rides
FROM public."2025_Trips_Combined_Data"
GROUP BY start_station_name		
ORDER BY count_of_rides DESC;


--- Popular Ending Stations by User Types ---

SELECT AVG(end_lat), AVG(end_lng), end_station_name, Count(Ride_id) as count_of_rides
FROM public."2025_Trips_Combined_Data"
GROUP BY end_station_name	
ORDER BY count_of_rides DESC;








------- EXPORTING DATA FOR VISUALIZATION -------


SELECT * 
FROM public."2025_Trips_Combined_Data";




