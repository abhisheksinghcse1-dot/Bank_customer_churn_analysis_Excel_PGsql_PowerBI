------------------BASIC ANALYSIS------------------
---CUSTOMER CHURNED 1
---CUSTOMER RETAINED 0

---SELECT * FROM custinfo
---SELECT * FROM acinfo

1---TOTAL CUSTOMERS
SELECT COUNT(DISTINCT customerid)
FROM custinfo;


2---TOTAL CHURNED VS RETAINED CUSTOMERS
SELECT COUNT(exited),
CASE WHEN exited=1 THEN 'CHURNED'
ELSE 'RETAINED' 
END as Status
FROM acinfo
GROUP BY exited;

3---CHURN PERCENTAGE OF BANK
SELECT COUNT(*) AS total_customers,
SUM(exited) AS total_churned_customers,
ROUND(SUM(exited)*100.00/COUNT(*),2)AS churned_percentage
FROM acinfo;


4---Total Customers by country
SELECT geography,COUNT(customerid)
FROM custinfo
GROUP BY geography;


5---Customers By Gender
SELECT gender,COUNT(customerid)
FROM custinfo
GROUP BY gender;



------------------INTERMEDIATE ANALYSIS------------------
--------------------(BUSINESS INSIGHT)--------------------------

6---AVG CREDIT SCORE CHURNED VS NON CHURNED CUSTOMERS
SELECT a.exited AS customer_status,
AVG(c.creditscore) AS avg_credit_score
FROM acinfo AS a
JOIN custinfo AS c
ON a.customerid=c.customerid
GROUP BY a.exited;



7---AVG BALANCE OF CHURNED VS RETAINED CUSTOMERS
SELECT CASE 
WHEN exited =1 THEN 'Churned'
ELSE 'Retained'
END AS Customer_status,
ROUND(AVG(balance),2) AS avg_balance
FROM acinfo
GROUP BY customer_status;



8---AVG AGE OF CHURNED VS RETAINED CUSTOMERS
SELECT CASE
WHEN a.exited = 1 THEN 'CHURNED'
ELSE 'RETAINED'
END AS Customer_status,
ROUND(AVG(c.age)) AS avg_age
FROM custinfo c
JOIN acinfo a
ON a.customerid=c.customerid
GROUP BY customer_status;


9---CHURN RATE BY GEOGRAPHY
SELECT c.geography,COUNT(*) AS Total_customers,
SUM(a.exited) AS total_churned_customers,
ROUND(100.00*SUM(exited)/COUNT(*),2) AS churned_percentage
FROM custinfo c
JOIN acinfo a 
ON c.customerid=a.customerid
GROUP BY c.geography;




10---CHURN RATE BY GENDER
SELECT c.gender,COUNT(*)AS total_customer,
SUM(exited) AS total_churned_customers,
ROUND(100.00*SUM(Exited)/COUNT(*),2)AS churn_percentage
FROM custinfo c
JOIN acinfo a
ON c.customerid=a.customerid
GROUP BY c.gender;



---------------------BUSINESS ANALYSIS--------------------------------------
-------------------CASE,AGGREGATION SEGMENTATION-----------------------------

11---CHURN RATE BY NO OF PRODUCTS
SELECT numofproducts, COUNT(*)AS total_customers,
SUM(exited) AS total_churned_customers,
ROUND(SUM(exited)*100.00/COUNT(*),2) AS churned_percentage
FROM acinfo
GROUP BY numofproducts;



12---CHURN RATE BY ACTIVE MEMBERSHIP
---ACTIVE MEMBER 0
---INACTIVE MEMBER 1
SELECT CASE
WHEN isactivemember = 1 THEN 'Active member'
ELSE 'inactivemember'
END AS member_status,
COUNT(*) AS total_customer,
SUM(exited) AS total_chuerned,
ROUND(SUM(exited)*100/COUNT(*),2)AS churned_percentage
FROM acinfo
GROUP BY member_status;



13---CHURN RATE BY CREDIT CARD OWNERSHIP
---CREDIT CARD HOLDER YES=1 ,NO=0
---SELECT * FROM acinfo
SELECT CASE
WHEN crcard = 1 THEN 'Credit Card Holder'
ELSE 'Non cedit card holder'
END AS CREDIT_CARD_OWNERSHIP,
COUNT(*) AS Total_customers,
SUM(exited) AS total_churned_customers,
ROUND(SUM(exited)*100/COUNT(*),2) AS churn_percentage
FROM acinfo
GROUP BY CREDIT_CARD_OWNERSHIP;



14---AVERAGE SALARY OF CHURNED VS RETAINED CUSTOMERS
SELECT 
CASE WHEN a.exited =1 THEN 'CHURNED'
ELSE 'RETAINED'
END AS customer_status,
ROUND(AVG(c.estimatedsalary),2) AS avg_salary
FROM custinfo c
JOIN acinfo a
ON c.customerid=a.customerid
GROUP BY customer_status;


15---HIGH VALUE CUSTOMER WHO CHURNED
SELECT customerid,
CASE 
WHEN balance >100000
AND numofproducts >=2
AND isactivemember =1
AND exited =0
THEN 'High Value customer'

WHEN balance >100000
AND isactivemember =1
THEN 'High Value at Risk'

ELSE 'Regular customer'

END AS customer_category
FROM acinfo;

16---SEGMENT CUSTOMERS BY BALANCE
---LOW BALANCE(<50000)
---MEDIUM BALANCE(>50000)
---HIGH BALANCE(>100000)

SELECT
CASE 
WHEN balance >100000 THEN 'High Balance customer'
WHEN balance > 50000 THEN 'Medium Balance customer'
ELSE 'Low balance customer'
END AS customer_segment,
COUNT(*)AS total_customers
FROM acinfo
GROUP BY customer_segment;

17---SEGMENT CHURN BY AGE GROUP
---18-30 GENZ GROUP
---30-45 GENM GROUP
---45-60 GENX GROUP
---SELECT * FROM custinfo
---select * FROM acinfo
SELECT CASE
WHEN age BETWEEN 18 AND 30 THEN 'GenZ'
WHEN age BETWEEN 30 AND 45 THEN 'GenM'
ELSE 'GENX'
END AS age_segment,
COUNT (*) AS total_customers,
SUM(a.exited)AS total_churned_customers,
ROUND(SUM(a.exited)*100.00/COUNT(*),2)AS churn_percentage
FROM acinfo a
JOIN custinfo c
ON a.customerid=c.customerid
GROUP BY age_segment;

19---TOP 10 BALANCE CUSTOMERS WHO CHURNED
SELECT customerid,balance
FROM acinfo
WHERE Exited='1'
ORDER BY balance desc
LIMIT 10;


20---FIND CUSTOMERS PROFILE WITH HIGH CHURN RISK
-->GROUP BY
--GEOGRAPHY
--GENDER
--AGE GROUP
--ACTIVE STATUS
SELECT c.customerid,c.geography,c.gender,c.age,a.isactivemember
FROM custinfo c
JOIN acinfo a
ON c.customerid=a.customerid
WHERE gender='Female' AND geography='Germany' AND age >45 AND isactivemember=0



21---PREDICT CHURN-PRONE PROFILE
---FIND PROFILE WITH HIGHEST CHURN LIKEHOOD BASED ON:
--COMBINATION OF
--COUNTRY 
--AGE
--BALANCE
--ACTIVE MEMBER
--PRODUCTS
SELECT c.customerid,surname,c.age,a.balance,a.numofproducts,a.isactivemember
FROM custinfo c
JOIN acinfo a
ON c.customerid=a.customerid
WHERE age >=45 AND balance >= '91108' AND isactivemember ='0' AND numofproducts >= '3'

-------------------------------------END--------------------------------------------------------
