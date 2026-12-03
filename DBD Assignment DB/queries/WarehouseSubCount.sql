USE Inventory
GO
-- Displays the suburbs that have more than 1 warehouse
SELECT *
FROM Warehouse
WHERE Suburb IN (
    SELECT Suburb
    FROM Warehouse
    GROUP BY Suburb
    HAVING COUNT(*) > 1
);