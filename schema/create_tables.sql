-- ===============================================================
-- File Name: create_tables.sql
-- Project: telecom-churn-analysis
-- Description: Create all tables for the telecom churn analysis
-- Author: Aisha
-- Date: 28-10-2026
-- ===============================================================

-- Create and use the database
CREATE DATABASE IF NOT EXISTS telecom_churn;
USE telecom_churn;

-- Drop existing tables (child tables first)
DROP TABLE IF EXISTS churn;
DROP TABLE IF EXISTS complaints;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS usage_records;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS customers;

-- 1. Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    birth_date DATE,
    city VARCHAR(50),
    signup_date DATE NOT NULL,
    segment VARCHAR(20)
);

-- Create Subscriptions Table
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    service_type ENUM('Mobile', 'Internet', 'Landline') NOT NULL,
    plan_name VARCHAR(50) NOT NULL,
    plan_tier ENUM('Basic', 'Premium', 'VIP') NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    contract_type ENUM('Monthly', 'Annual') NOT NULL,
    status ENUM('Active', 'Cancelled', 'Suspended') DEFAULT 'Active' NOT NULL,
    payment_method ENUM('Card', 'Transfer', 'Cash', 'AutoPay') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)

);

-- Create Usage Table
CREATE TABLE usage_records (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id INT NOT NULL,
    usage_date DATE NOT NULL,
    usage_type ENUM('call', 'data', 'sms') NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id)
);

-- Create Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Paid', 'Late', 'Failed') NOT NULL,
    payment_method ENUM('Card', 'Transfer', 'Cash', 'AutoPay') NOT NULL,
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id)
);

-- Create Complaints Table
CREATE TABLE complaints (
    complaint_id INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id INT NOT NULL,
    complaint_date DATE NOT NULL,
    complaint_type ENUM('Billing', 'Network', 'Service', 'Other') NOT NULL,
    resolution_status ENUM('Resolved', 'Pending', 'Unresolved') NOT NULL,
    resolution_date DATE,
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id)
);

-- Create Churn Table
CREATE TABLE churn (
    churn_id INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id INT NOT NULL,
    churn_date DATE NOT NULL,
    churn_reason ENUM('Too_Expensive', 'Bad_Service', 'Moved', 'Competitor', 'Other') NOT NULL,
    reactivation_date DATE,
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(subscription_id)
);