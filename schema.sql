
CREATE TABLE Orders (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Platform VARCHAR(20),
    City VARCHAR(50),
    Customer_ID VARCHAR(20),
    Product_Category VARCHAR(50),
    Product_Name VARCHAR(100),
    Quantity INT,
    Unit_Price FLOAT,
    Discount FLOAT,
    Delivery_Time_Minutes INT,
    Delivery_Fee FLOAT,
    Order_Time TIMESTAMP,
    Payment_Method VARCHAR(20),
    Rating FLOAT,
    Delivery_Status VARCHAR(20),
    Store_Type VARCHAR(30),
    Inventory_Level INT,
    Festival_Season VARCHAR(10)
);
