# Summer Camp Data Analysis – SQL Project

# Overview
This project simulates a Summer Camp Management System using Microsoft SQL Server (SSMS).  
It focuses on creating a database, generating synthetic data, and performing analytical queries to explore participant demographics and camp activities.

The script file `SARVESHWARARAM_SUMMERCAMPASSIGNMENT.sql` automates the creation of camp, participant, and visit data, followed by queries for data insights.


#Tasks Implemented

# Task 1 – Database Model Creation
Created three main tables:
- Participants – Details of individuals attending camps.  
- Camps – Information about each camp (title, duration, price, capacity).  
- Visits – Tracks which participant attended which camp and when.  

Primary and foreign key relationships ensure referential integrity.

#Task 2 – Data Population
- Generates 5,000 participants with randomized names, gender, age, DOB, email, and phone number.  
- Adds camp records for multiple programs:
  - Nature Adventure  
  - Coding Bootcamp  
  - Sports Fiesta  
  - Art & Craft Week  
- Inserts 8,000 visit records, assigning participants to random camps over the last 3 years.

#Task 3 – Analytical Queries
- Gender Distribution by Generation – Groups participants as Gen X, Millennials, Gen Z, or Gen Alpha and counts gender-wise totals.  
- Participant Analysis – Example query shows total camp visits made by “Lakshmi” in the past 3 years.  
- Data Display Queries – Lists all participants, camps, and visits for verification.
  
#Requirements
- Microsoft SQL Server Management Studio (SSMS)  
- Run the `.sql` file as a single executable script
- Ensure temporary table creation is enabled.

#How to Run
1. Open SSMS and connect to your SQL Server instance.  
2. Load the file `SARVESHWARARAM_SUMMERCAMPASSIGNMENT.sql`.  
3. Execute the script (press F5).  
4. Check the Results tab to view data and query outputs.

#Expected Results
- Mock data for 5,000 participants and 8,000 visits generated.  
- Insights on generation and gender distribution.  
- Analysis of participant engagement and camp popularity.

#Author
Sarveshwara Ram
