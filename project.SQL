SELECT COUNT(*) FROM walmart;

SELECT
	COUNT(DISTINCT branch)
FROM walmart;

SELECT
	MAX(quantity)
FROM
	walmart;



-- Business Problems
-- Q1. Find different payment method and number of transactions, number of qty sold
SELECT
	payment_method,
	COUNT(*) as no_payments,
	SUM(quantity) as no_qty_sold
FROM
	walmart
GROUP BY
	payment_method;

-- Q2. Identify the highest rated category in each branch, displaying the branch, category, AVG rating
SELECT * 
FROM
(	SELECT
		branch,
		category,
		AVG(rating) as avg_rating,
		RANK() OVER(PARTITION BY branch ORDER BY AVG(rating) DESC) as rank
	FROM walmart
	GROUP BY 1, 2
)
WHERE rank = 1;


-- Q3. Identify the busiest day for each branch based on the number of transactions
SELECT * 
FROM 
(	SELECT
		branch,
		TO_CHAR(TO_DATE(date, 'DD/MM/YY'), 'DAY') as day_name,
		COUNT(*) as no_transactions,
		RANK() OVER(PARTITION BY branch ORDER BY COUNT(*) DESC) as rank
	FROM 
		walmart
	GROUP BY 1, 2
)
WHERE
	rank = 1;

-- Q4. Calculate total qty of items sold per payment method
SELECT
	payment_method,
	COUNT(*) as no_payments,
	SUM(quantity) as no_qty_sold
FROM
	walmart
GROUP BY
	payment_method;

-- Q5. Determine the avg, min, and max rating of category for each city
SELECT
	city,
	category,
	MIN(rating) as min_rating,
	MAX(rating) as max_rating,
	AVG(rating) as avg_rating
FROM
	walmart
GROUP BY
	1, 2;

-- Q6. Calculate total profit for each category by considering total profit as (unit price * quantity * profit margin)
--	   List category and total profit order from highest to lowest profit
SELECT
	category,
	SUM(total) as total_revenue,
	SUM(total * profit_margin) as profit
FROM 
	walmart
GROUP BY 1;

-- Q7. Determine the most common payment method for each branch. Display branch and preferred payment method

WITH cte
AS
(
	SELECT 
		branch, 
		payment_method,
		count(*) as total_trans,
		RANK() OVER(PARTITION BY branch ORDER BY COUNT(*) DESC) as rank
	FROM
		walmart
	GROUP BY
		1, 2
)

SELECT * 
FROM cte
WHERE rank = 1;

-- Q8. Categorize sales into 3 groups MORNING, AFTERNOON, EVENING
--     Find out each of the shift and number of invoices
SELECT 
	branch,
	CASE 
		WHEN EXTRACT (HOUR FROM time::time) < 12 THEN 'Morning'
		WHEN EXTRACT(HOUR FROM time::time) BETWEEN 12 AND 17 THEN 'Afternoon'
		ELSE 'Evening'
	END day_time,
	COUNT(*)
FROM 
	walmart
GROUP BY 1, 2
ORDER BY 1, 3 DESC;

	
	


	
	