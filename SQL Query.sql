
USE master;
GO

IF DB_ID('Ecommerce_P2') IS NOT NULL
BEGIN
    ALTER DATABASE Ecommerce_P2
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE Ecommerce_P2;
END
GO

CREATE DATABASE Ecommerce_P2;
GO

USE Ecommerce_P2;
GO


/* ============================================================
   1) CUSTOMERS
   ============================================================ */

CREATE TABLE Customers
(
    CustomerID      INT IDENTITY(1,1) PRIMARY KEY,
    FirstName       VARCHAR(50) NOT NULL,
    LastName        VARCHAR(50) NOT NULL,
    Email           VARCHAR(100) NOT NULL UNIQUE,
    City            VARCHAR(50) NOT NULL,
    SignupDate      DATE NOT NULL
);
GO


/* ============================================================
   2) PRODUCTS
   ============================================================ */

CREATE TABLE Products
(
    ProductID       INT IDENTITY(1,1) PRIMARY KEY,
    ProductName     VARCHAR(100) NOT NULL,
    Category        VARCHAR(50) NOT NULL,
    UnitPrice       DECIMAL(10,2) NOT NULL,
    StockQuantity   INT NOT NULL
);
GO


/* ============================================================
   3) ORDERS
   ============================================================ */

CREATE TABLE Orders
(
    OrderID         INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID      INT NOT NULL,
    OrderDate       DATE NOT NULL,
    OrderStatus     VARCHAR(20) NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
GO


/* ============================================================
   4) ORDER ITEMS
   ============================================================ */

CREATE TABLE Order_Items
(
    OrderItemID     INT IDENTITY(1,1) PRIMARY KEY,
    OrderID         INT NOT NULL,
    ProductID       INT NOT NULL,
    Quantity        INT NOT NULL,
    UnitPrice       DECIMAL(10,2) NOT NULL,
    DiscountPct     DECIMAL(5,2) NOT NULL,

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
GO


/* ============================================================
   5) INSERT CUSTOMERS
   200 CUSTOMERS
   ============================================================ */

;WITH Numbers AS
(
    SELECT TOP (200)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO Customers
(
    FirstName,
    LastName,
    Email,
    City,
    SignupDate
)
SELECT
    CASE ((n - 1) % 20)
        WHEN 0 THEN 'Ahmed'
        WHEN 1 THEN 'Mohamed'
        WHEN 2 THEN 'Omar'
        WHEN 3 THEN 'Youssef'
        WHEN 4 THEN 'Ali'
        WHEN 5 THEN 'Khaled'
        WHEN 6 THEN 'Mostafa'
        WHEN 7 THEN 'Amr'
        WHEN 8 THEN 'Mahmoud'
        WHEN 9 THEN 'Hassan'
        WHEN 10 THEN 'Mariam'
        WHEN 11 THEN 'Sara'
        WHEN 12 THEN 'Nour'
        WHEN 13 THEN 'Salma'
        WHEN 14 THEN 'Menna'
        WHEN 15 THEN 'Hana'
        WHEN 16 THEN 'Reem'
        WHEN 17 THEN 'Aya'
        WHEN 18 THEN 'Farah'
        ELSE 'Nada'
    END,

    CASE ((n - 1) % 15)
        WHEN 0 THEN 'Ali'
        WHEN 1 THEN 'Hassan'
        WHEN 2 THEN 'Mahmoud'
        WHEN 3 THEN 'Khaled'
        WHEN 4 THEN 'Ibrahim'
        WHEN 5 THEN 'Mostafa'
        WHEN 6 THEN 'Samir'
        WHEN 7 THEN 'Adel'
        WHEN 8 THEN 'Fathy'
        WHEN 9 THEN 'Said'
        WHEN 10 THEN 'Tarek'
        WHEN 11 THEN 'Ayman'
        WHEN 12 THEN 'Gamal'
        WHEN 13 THEN 'Wael'
        ELSE 'Ashraf'
    END,

    CONCAT('customer', n, '@ecommerce.com'),

    CASE ((n - 1) % 10)
        WHEN 0 THEN 'Cairo'
        WHEN 1 THEN 'Giza'
        WHEN 2 THEN 'Alexandria'
        WHEN 3 THEN 'Mansoura'
        WHEN 4 THEN 'Tanta'
        WHEN 5 THEN 'Kafr El Sheikh'
        WHEN 6 THEN 'Damietta'
        WHEN 7 THEN 'Port Said'
        WHEN 8 THEN 'Ismailia'
        ELSE 'Suez'
    END,

    DATEADD(
        DAY,
        ((n * 17) % 330),
        '2025-01-01'
    )

FROM Numbers;
GO


/* ============================================================
   6) INSERT PRODUCTS
   50 PRODUCTS
   ============================================================ */

;WITH Numbers AS
(
    SELECT TOP (50)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO Products
(
    ProductName,
    Category,
    UnitPrice,
    StockQuantity
)
SELECT
    CONCAT('Product ', n),

    CASE ((n - 1) % 6)
        WHEN 0 THEN 'Electronics'
        WHEN 1 THEN 'Accessories'
        WHEN 2 THEN 'Audio'
        WHEN 3 THEN 'Mobile'
        WHEN 4 THEN 'Home'
        ELSE 'Gaming'
    END,

    CAST(
        CASE ((n - 1) % 10)
            WHEN 0 THEN 500
            WHEN 1 THEN 900
            WHEN 2 THEN 1200
            WHEN 3 THEN 1800
            WHEN 4 THEN 2500
            WHEN 5 THEN 3500
            WHEN 6 THEN 5000
            WHEN 7 THEN 7500
            WHEN 8 THEN 12000
            ELSE 20000
        END
        + ((n % 5) * 100)
        AS DECIMAL(10,2)
    ),

    20 + ((n * 13) % 180)

FROM Numbers;
GO


/* ============================================================
   7) INSERT ORDERS
   2000 ORDERS
   ============================================================ */

;WITH Numbers AS
(
    SELECT TOP (2000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO Orders
(
    CustomerID,
    OrderDate,
    OrderStatus
)
SELECT

    /* CustomerID
       Creates many repeat purchases */
    CASE
        WHEN n <= 20
            THEN ((n - 1) % 10) + 1

        WHEN n <= 100
            THEN ((n * 7) % 50) + 1

        ELSE
            ((n * 17) % 200) + 1
    END,

    /* Order Date */
    DATEADD(
        DAY,
        (n * 3) % 700,
        '2025-01-05'
    ),

    /* Order Status */
    CASE
        WHEN n % 20 = 0 THEN 'Cancelled'
        WHEN n % 15 = 0 THEN 'Pending'
        ELSE 'Completed'
    END

FROM Numbers;
GO


/* ============================================================
   8) INSERT ORDER ITEMS
   1-4 ITEMS PER ORDER
   ============================================================ */

INSERT INTO Order_Items
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    DiscountPct
)
SELECT
    o.OrderID,

    p.ProductID,

    1 + ((o.OrderID + x.ItemNo) % 5),

    p.UnitPrice,

    CASE
        WHEN (o.OrderID + x.ItemNo) % 10 = 0 THEN 0.20
        WHEN (o.OrderID + x.ItemNo) % 7 = 0 THEN 0.15
        WHEN (o.OrderID + x.ItemNo) % 5 = 0 THEN 0.10
        WHEN (o.OrderID + x.ItemNo) % 3 = 0 THEN 0.05
        ELSE 0.00
    END

FROM Orders o

CROSS APPLY
(
    SELECT 1 AS ItemNo
    UNION ALL
    SELECT 2
    WHERE o.OrderID % 4 >= 1
    UNION ALL
    SELECT 3
    WHERE o.OrderID % 4 >= 2
    UNION ALL
    SELECT 4
    WHERE o.OrderID % 4 = 3
) x

CROSS APPLY
(
    SELECT
        ((o.OrderID * 7 + x.ItemNo * 11) % 50) + 1
        AS ProductID
) ProductChoice

JOIN Products p
    ON p.ProductID = ProductChoice.ProductID;
GO


/* ============================================================
   9) BASIC CHECKS
   ============================================================ */

SELECT
    'Customers' AS TableName,
    COUNT(*) AS [RowCount]
FROM Customers

UNION ALL

SELECT
    'Products',
    COUNT(*)
FROM Products

UNION ALL

SELECT
    'Orders',
    COUNT(*)
FROM Orders

UNION ALL

SELECT
    'Order_Items',
    COUNT(*)
FROM Order_Items;
GO


/* ============================================================
   10) SAMPLE DATA
   ============================================================ */

SELECT TOP (20)
    *
FROM Customers
ORDER BY CustomerID;
GO


SELECT TOP (20)
    *
FROM Products
ORDER BY ProductID;
GO


SELECT TOP (20)
    *
FROM Orders
ORDER BY OrderID;
GO


SELECT TOP (30)
    *
FROM Order_Items
ORDER BY OrderItemID;
GO


/* ============================================================
   11) COMPLETE E-COMMERCE VIEW
   ============================================================ */

SELECT TOP (50)

    c.CustomerID,

    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,

    c.City,

    o.OrderID,

    o.OrderDate,

    o.OrderStatus,

    p.ProductName,

    p.Category,

    oi.Quantity,

    oi.UnitPrice,

    oi.DiscountPct,

    oi.Quantity
        * oi.UnitPrice
        * (1 - oi.DiscountPct) AS LineTotal

FROM Customers c

JOIN Orders o
    ON c.CustomerID = o.CustomerID

JOIN Order_Items oi
    ON o.OrderID = oi.OrderID

JOIN Products p
    ON oi.ProductID = p.ProductID

ORDER BY
    c.CustomerID,
    o.OrderDate;
GO



/* ============================================================
   DATABASE READY
   ============================================================ */

PRINT '============================================';
PRINT 'Ecommerce_P2 Database Created Successfully';
PRINT '============================================';
PRINT 'Customers: 200';
PRINT 'Products: 50';
PRINT 'Orders: 2000';
PRINT 'Order Items: generated automatically';
PRINT '============================================';
GO


/* ============================================================
   CUSTOMER ANALYTICS
   ============================================================ */

USE Ecommerce_P2;
GO


/* ============================================================
   12) CUSTOMER RETENTION
   Active Customer: 1 or more completed orders
   Repeat Customer: 2 or more completed orders
   Repeat Purchase Rate = Repeat Customers / Active Customers
   ============================================================ */

;WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS CompletedOrders
    FROM Orders
    WHERE OrderStatus = 'Completed'
    GROUP BY CustomerID
),
CustomerCounts AS
(
    SELECT
        COUNT(*) AS ActiveCustomers,
        SUM(CASE WHEN CompletedOrders >= 2 THEN 1 ELSE 0 END) AS RepeatCustomers
    FROM CustomerOrders
)
SELECT
    ActiveCustomers,
    RepeatCustomers,
    CAST(
        100.0 * RepeatCustomers / NULLIF(ActiveCustomers, 0)
        AS DECIMAL(10, 2)
    ) AS RepeatPurchaseRatePct
FROM CustomerCounts;
GO


/* ============================================================
   13) CUSTOMER SEGMENTATION
   Gold: 10 or more completed orders
   Silver: 7 to 9 completed orders
   Bronze: 1 to 6 completed orders
   ============================================================ */

;WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS CompletedOrders
    FROM Orders
    WHERE OrderStatus = 'Completed'
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    CompletedOrders,
    CASE
        WHEN CompletedOrders >= 10 THEN 'Gold'
        WHEN CompletedOrders BETWEEN 7 AND 9 THEN 'Silver'
        WHEN CompletedOrders BETWEEN 1 AND 6 THEN 'Bronze'
    END AS CustomerSegment
FROM CustomerOrders
ORDER BY CompletedOrders DESC;
GO


/* ============================================================
   14) CUSTOMER LIFETIME VALUE (LTV)
   Revenue = Quantity * UnitPrice * (1 - DiscountPct)
   Include completed orders only.
   Window function calculates customer-level LTV while
   preserving the individual revenue rows.
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        o.OrderID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
)
SELECT
    CustomerID,
    OrderID,
    Revenue,
    SUM(Revenue) OVER (PARTITION BY CustomerID) AS CustomerLTV
FROM CustomerRevenue
ORDER BY CustomerID, OrderID;
GO


/* ============================================================
   15) LTV ANALYSIS - TOP 10 CUSTOMERS
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
),
CustomerLTV AS
(
    SELECT
        CustomerID,
        SUM(Revenue) AS LTV
    FROM CustomerRevenue
    GROUP BY CustomerID
)
SELECT TOP (10)
    CustomerID,
    LTV
FROM CustomerLTV
ORDER BY LTV DESC;
GO


/* ============================================================
   16) AVERAGE LTV
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
),
CustomerLTV AS
(
    SELECT
        CustomerID,
        SUM(Revenue) AS LTV
    FROM CustomerRevenue
    GROUP BY CustomerID
)
SELECT
    AVG(LTV) AS AverageLTV
FROM CustomerLTV;
GO


/* ============================================================
   17) AVERAGE LTV BY CUSTOMER SEGMENT
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
),
CustomerLTV AS
(
    SELECT
        CustomerID,
        SUM(Revenue) AS LTV
    FROM CustomerRevenue
    GROUP BY CustomerID
),
CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS CompletedOrders
    FROM Orders
    WHERE OrderStatus = 'Completed'
    GROUP BY CustomerID
),
CustomerSegments AS
(
    SELECT
        CustomerID,
        CASE
            WHEN CompletedOrders >= 10 THEN 'Gold'
            WHEN CompletedOrders BETWEEN 7 AND 9 THEN 'Silver'
            WHEN CompletedOrders BETWEEN 1 AND 6 THEN 'Bronze'
        END AS Segment
    FROM CustomerOrders
)
SELECT
    cs.Segment,
    AVG(cl.LTV) AS AverageLTV
FROM CustomerSegments AS cs
INNER JOIN CustomerLTV AS cl
    ON cs.CustomerID = cl.CustomerID
GROUP BY cs.Segment
ORDER BY
    CASE cs.Segment
        WHEN 'Gold' THEN 1
        WHEN 'Silver' THEN 2
        WHEN 'Bronze' THEN 3
    END;
GO


/* ============================================================
   18) QUERY OPTIMIZATION - BEFORE INDEX
   In SSMS, enable Include Actual Execution Plan (Ctrl+M)
   and execute this query BEFORE creating the index.
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
),
CustomerLTV AS
(
    SELECT
        CustomerID,
        SUM(Revenue) AS LTV
    FROM CustomerRevenue
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    LTV
FROM CustomerLTV
ORDER BY LTV DESC;
GO


/* ============================================================
   19) CREATE INDEX
   OrderID is used in the join.
   Included columns cover the revenue calculation.
   ============================================================ */

CREATE NONCLUSTERED INDEX IX_OrderItems_OrderID
ON Order_Items (OrderID)
INCLUDE (Quantity, UnitPrice, DiscountPct);
GO


/* ============================================================
   20) QUERY OPTIMIZATION - AFTER INDEX
   Execute the same query again with Actual Execution Plan on.
   Compare the execution plans and statistics with the
   BEFORE INDEX execution.
   ============================================================ */

;WITH CustomerRevenue AS
(
    SELECT
        o.CustomerID,
        oi.Quantity * oi.UnitPrice * (1 - oi.DiscountPct) AS Revenue
    FROM Orders AS o
    INNER JOIN Order_Items AS oi
        ON o.OrderID = oi.OrderID
    WHERE o.OrderStatus = 'Completed'
),
CustomerLTV AS
(
    SELECT
        CustomerID,
        SUM(Revenue) AS LTV
    FROM CustomerRevenue
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    LTV
FROM CustomerLTV
ORDER BY LTV DESC;
GO

/* End of Customer Analytics Project */
