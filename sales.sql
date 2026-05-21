create schema sales ;
create  table  sales.Customers (
                                   CustomerID serial primary key,
                                   FirstName varchar(50) not null ,
                                   LastName varchar(50) not null ,
                                   Email varchar(100) not null unique,
                                   Phone varchar(20)
);
create  table  sales.Products (
                                  ProductID serial primary key,
                                  ProductName varchar(100) not null ,
                                  Price NUMERIC(10,2) not null ,
                                  StockQuantity int not null
);
create table  sales.Orders (
                               OrderID serial primary key,
                               CustomerID int not null ,
                               OrderDate date not null ,
                               foreign key (CustomerID) references sales.Customers(CustomerID)
);
create table  sales.OrderItems (
                                   OrderItemID serial primary key,
                                   OrderID int not null ,
                                   ProductID int not null ,
                                   Quantity int check ( Quantity >= 1 ) not null ,
                                   foreign key (OrderID) references sales.Orders(OrderID),
                                   foreign key (ProductID) references sales.Products(ProductID)
);