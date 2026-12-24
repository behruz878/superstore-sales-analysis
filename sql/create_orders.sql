SELECT
    TRY_CAST(Row_ID AS int)               AS Row_ID,
    Order_ID,
    TRY_CONVERT(date, Order_Date, 101)    AS Order_Date,
    TRY_CONVERT(date, Ship_Date, 101)     AS Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    TRY_CAST(Sales AS decimal(12,4))      AS Sales,
    TRY_CAST(Quantity AS int)             AS Quantity,
    TRY_CAST(Discount AS decimal(4,2))    AS Discount,
    TRY_CAST(Profit AS decimal(12,4))     AS Profit
INTO orders
FROM superstore_clean;