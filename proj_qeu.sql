-- Q1. Which vehicles are available to sell right now?
SELECT VIN, VehicleYear, Make, Model, Color
FROM Vehicle
WHERE Status = 'Available'
ORDER BY Make, Model;


-- Q2. Which used vehicles have fewer than 60,000 miles?
SELECT Vehicle.VIN, Vehicle.Make, Vehicle.Model, Vehicle.VehicleYear, Used_Vehicle.Mileage
FROM Vehicle
JOIN Used_Vehicle
ON Vehicle.VIN = Used_Vehicle.VIN
WHERE Used_Vehicle.Mileage < 60000
ORDER BY Used_Vehicle.Mileage;


-- Q3. Which new vehicles have an MSRP between $30,000 and $45,000?
SELECT Vehicle.Make, Vehicle.Model, Vehicle.VehicleYear, New_Vehicle.MSRP
FROM Vehicle
JOIN New_Vehicle
ON Vehicle.VIN = New_Vehicle.VIN
WHERE New_Vehicle.MSRP BETWEEN 30000 AND 45000
ORDER BY New_Vehicle.MSRP DESC;


-- Q4. What vehicle did each customer buy, and when?
SELECT Customer.Name, Vehicle.Make, Vehicle.Model, "Transaction".SalesDate, "Transaction".Amount
FROM "Transaction"
JOIN Customer
ON "Transaction".CustomerID = Customer.CustomerID
JOIN Vehicle
ON "Transaction".VIN = Vehicle.VIN
ORDER BY Customer.Name;


-- Q5. How many vehicles has each salesperson sold, and how much revenue did they bring in?
SELECT Employee.NAME AS Salesperson,
COUNT(*) AS VehiclesSold,
SUM("Transaction".Amount) AS TotalRevenue
FROM "Transaction"
JOIN Employee
ON "Transaction".SalespersonID = Employee.EmployeeID
GROUP BY Employee.NAME
ORDER BY TotalRevenue DESC;


-- Q6. Which salespeople have sold more than one vehicle?
SELECT Employee.NAME AS Salesperson,
COUNT(*) AS VehiclesSold
FROM "Transaction"
JOIN Employee
ON "Transaction".SalespersonID = Employee.EmployeeID
GROUP BY Employee.NAME
HAVING COUNT(*) > 1;


-- Q7. What are the lowest, highest and average sale amounts across all sales?
SELECT COUNT(*) AS TotalSales,
MIN(Amount) AS LowestSale,
MAX(Amount) AS HighestSale,
ROUND(AVG(Amount), 2) AS AverageSale
FROM "Transaction";


-- Q8. Which available vehicles should we feature: new vehicles with an MSRP over $35,000, or used vehicles under 60,000 miles?
SELECT Vehicle.Make, Vehicle.Model, Vehicle.VehicleYear
FROM Vehicle
JOIN New_Vehicle
ON Vehicle.VIN = New_Vehicle.VIN
WHERE Vehicle.Status = 'Available' AND New_Vehicle.MSRP > 35000
UNION
SELECT Vehicle.Make, Vehicle.Model, Vehicle.VehicleYear
FROM Vehicle
JOIN Used_Vehicle
ON Vehicle.VIN = Used_Vehicle.VIN
WHERE Vehicle.Status = 'Available' AND Used_Vehicle.Mileage < 60000;


-- Q9. Which customers have bought both a new vehicle and a used vehicle?
SELECT Customer.CustomerID, Customer.Name
FROM Customer
JOIN "Transaction"
ON Customer.CustomerID = "Transaction".CustomerID
JOIN New_Vehicle
ON "Transaction".VIN = New_Vehicle.VIN
INTERSECT
SELECT Customer.CustomerID, Customer.Name
FROM Customer
JOIN "Transaction"
ON Customer.CustomerID = "Transaction".CustomerID
JOIN Used_Vehicle
ON "Transaction".VIN = Used_Vehicle.VIN;


-- Q10. How many vehicles do we have in each status (Available, Pending, Sold)?
SELECT Status, COUNT(*) AS NumVehicles
FROM Vehicle
GROUP BY Status
ORDER BY Status;