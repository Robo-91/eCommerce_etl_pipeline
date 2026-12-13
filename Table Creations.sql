/* Warehouse Creation */
USE RetailAnalyticsDW;

CREATE TABLE DimLocation (
	LocationKey INT IDENTITY(1,1) PRIMARY KEY,
	ZipCodePrefix VARCHAR(25),
	City VARCHAR(100),
	State CHAR(2),
)

CREATE TABLE DimCustomer (
	CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
	CustomerSourceId VARCHAR(35),
	CustomerSourceUniqueId VARCHAR(35),
	LocationKey INT
)

CREATE TABLE DimSeller (
	SellerKey INT IDENTITY(1,1) PRIMARY KEY,
	SellerSourceId VARCHAR(35),
	LocationKey INT
)

CREATE TABLE DimProduct (
	ProductKey INT IDENTITY(1,1) PRIMARY KEY,
	ProductSourceId VARCHAR(35),
	ProductCategoryName VARCHAR(100),
	ProductCategoryNameEnglish VARCHAR(100),
	ProductWeightGrams INT,
	ProductLengthCm INT,
	ProductHeightCm INT,
	ProductWidthCm INT
)

CREATE TABLE DimDate (
	DateKey INT PRIMARY KEY,
	FullDate DATE,
	DayOfMonth TINYINT,
	DayOfWeekNumber TINYINT,
	DayOfWeekName VARCHAR(15),
	DayOfYear SMALLINT,
	WeekOfYear TINYINT,
	MonthNumber TINYINT,
	MonthShortName CHAR(3),
	QuarterNumber TINYINT,
	Year INT,
	IsWeekend BIT
)

/* Fact Tables */

CREATE TABLE FactOrderItem (
	OrderItemKey INT IDENTITY(1,1) PRIMARY KEY,
	OrderSourceId VARCHAR(35),
	ProductKey INT,
	OrderItemNumber INT,
	SellerKey INT,
	CustomerKey INT,
	OrderPurchaseDateKey INT,
	ShippingLimitDateKey INT,
	Price DECIMAL(18,2),
	FreightValue DECIMAL(18,2)
)

CREATE TABLE FactOrder (
	OrderKey INT IDENTITY(1,1) PRIMARY KEY,
	OrderSourceId VARCHAR(35),
	CustomerKey INT,
	OrderStatus VARCHAR(25),
	OrderPurchaseDateKey INT,
	OrderApprovedDateKey INT,
	OrderDeliveredCarrierDateKey INT,
	OrderDeliveredCustomerDateKey INT,
	OrderEstimatedDeliveryDateKey INT,
	CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey),
	CONSTRAINT FK_Orders_OrderPurchaseDate FOREIGN KEY (OrderPurchaseDateKey) REFERENCES DimDate(DateKey)
)

CREATE TABLE FactOrderPayment (
	OrderPaymentKey INT IDENTITY(1,1) PRIMARY KEY,
	OrderId VARCHAR(35),
	PaymentSequential INT,
	PaymentType VARCHAR(15),
	PaymentInstallments INT,
	PaymentValue NUMERIC(18,2)
)

CREATE TABLE FactOrderReview (
	OrderReviewKey INT IDENTITY(1,1) PRIMARY KEY,
	ReviewSourceId VARCHAR(35),
	OrderId VARCHAR(35),
	ReviewScore INT,
	ReviewCommentTitle VARCHAR(50),
	ReviewCommentMessage VARCHAR(500),
	ReviewCreationDateKey INT,
	ReviewAnswerDateKey INT,
	CustomerKey INT,
	OrderPurchaseDateKey INT
)

/*
	carapicuiba
	carapicuíba
*/