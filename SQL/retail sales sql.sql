CREATE DATABASE netflix_user_base;
SELECT * FROM netflixuser;
select * FROM device;
select * FROM country;
select * FROM gender;
select * FROM subscription;


-- Q1. Average monthly revenue per country 
SELECT c.country,
       AVG(n.monthly_revenue) AS avg_monthly_revenue
FROM netflixuser n
JOIN country c 
     ON n.country_id = c.country_id
GROUP BY c.country;

-- Q2. How many users per device ?
SELECT d.device ,
       COUNT(*) AS total_users
FROM netflixuser n 
join device d on n.device_id = d.device_id
GROUP BY d.device_id;

-- Q3. Retrieve every user LMP (Last Monthly Payment)
SELECT user_id , LMP from netflixuser;

-- Q4. Minimum Age of user per gender ?
SELECT g.gender,
       MIN(age) AS minimum_age
FROM netflixuser n 
join gender g on n.gender_id=g.gender_id
GROUP BY g.gender_id;

-- Q5. Retrieve all netflixuser details where their age is greater than average age of users 
SELECT *
FROM netflixuser
WHERE age > (
    SELECT AVG(age)
    FROM netflixuser
);

-- Q6. Count the total number of users for tablet and laptop 
SELECT d.device,
       COUNT(*) AS total_users
FROM netflixuser n
JOIN device d
     ON n.device_id = d.device_id
WHERE d.device IN ('Tablet', 'Laptop')
GROUP BY d.device;

-- Q7. How many users per country where their age is between 30 to 40 ?
SELECT c.country, n.age ,
       COUNT(*) AS total_users
FROM netflixuser n
JOIN country c
     ON n.country_id = c.country_id
WHERE n.age BETWEEN 30 AND 40
GROUP BY c.country,n.age;

-- Q8. Total monthly revenue for premium and standard 
SELECT s.Subscription_Type,
       SUM(n.monthly_revenue) AS total_revenue
FROM netflixuser n
JOIN subscription s
     ON n.subscription_id = s.subscription_code
WHERE s.Subscription_Type IN ('Premium', 'Standard')
GROUP BY s.Subscription_Type;




