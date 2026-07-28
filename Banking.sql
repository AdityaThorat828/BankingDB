CREATE DATABASE BankingDB;
USE BankingDB;
CREATE TABLE Customers (
                CustomerID int primary key,
                FirstName  Varchar(50),
                LastName   Varchar(50),
                Email      Varchar(100),
                Phone      Varchar(15),
                AccountCreationDate date
);
describe customers;