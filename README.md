# Taxi Station Management System (PostgreSQL)

This project was developed as part of my Database Systems course.  
It provides a relational database schema and logic for managing a taxi station, including drivers, taxis, customers, rides, and payment methods.

## Features
- **Tables**: Driver, Taxi, Customer, PaymentMethod, CustomerPaymentMethod, Ride
- **Constraints**: Primary keys, foreign keys, and CHECK (e.g., ride status: 'completed', 'canceled', 'pending')
- **Triggers**:
  - Prevent negative ride fares
  - Prevent scheduling rides more than 30 days ahead
  - Prevent changing driver after ride completion
  - Prevent cancellation of rides after booking
  - Cascade deletion of customer-payment links
- **Seed Data**: Example data for drivers, taxis, customers, rides, and payments
- **Queries**: Predefined SQL queries to analyze rides, customers, revenue, and constraints

## Files
- `taxi_station_db.sql` – Schema, triggers, seed data  
- `queries_taxi_station_db.sql` – Example queries for analysis and trigger validation  

## Setup
1. Create a new PostgreSQL database:
   ```sql
   CREATE DATABASE taxi_station;
