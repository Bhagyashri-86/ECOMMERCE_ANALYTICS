INSERT INTO CUSTOMERS  VALUES
(1,'JAY SHARAM','MUMBAI','2023-01-10'),
(2,'BHAGYA','PUNE','2024-11-10'),
(3,'RAHUL PAWAR','BEED','2021-11-11'),
(4,'Sneha Iyer','Bangalore','2023-04-12'),
(5,'Arjun Singh','Pune','2023-05-20'),
(6,'Neha Gupta','Delhi','2023-06-18'),
(7,'Karan Mehta','Mumbai','2023-07-22'),
(8,'Pooja Nair','Kochi','2023-08-11');
INSERT INTO PRODUCTS VALUES
(101,'Laptop','Electronics',55000),
(102,'Smartphone','Electronics',30000),
(103,'Headphones','Electronics',2000),
(104,'Office Chair','Furniture',7000),
(105,'Desk Table','Furniture',12000),
(106,'Running Shoes','Fashion',4000),
(107,'Backpack','Fashion',1500),
(108,'Watch','Accessories',3500);
INSERT INTO orders VALUES
(1001,1,'2023-09-01'),
(1002,2,'2023-09-03'),
(1003,1,'2023-09-10'),
(1004,3,'2023-09-12'),
(1005,4,'2023-09-15'),
(1006,5,'2023-09-18'),
(1007,2,'2023-09-20'),
(1008,6,'2023-09-25');
INSERT INTO order_items VALUES
(1,1001,101,1),
(2,1001,103,2),
(3,1002,102,1),
(4,1003,104,1),
(5,1004,106,2),
(6,1005,105,1),
(7,1006,108,1),
(8,1007,107,3),
(9,1008,103,1);
INSERT INTO payments VALUES
(1,1001,59000,'UPI'),
(2,1002,30000,'Card'),
(3,1003,7000,'UPI'),
(4,1004,8000,'Cash'),
(5,1005,12000,'Card'),
(6,1006,3500,'UPI'),
(7,1007,4500,'UPI'),
(8,1008,2000,'Cash');
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;
SELECT * FROM PRODUCTS ;
SELECT * FROM ORDER_ITEMS;
SELECT * FROM PAYMENTS;
