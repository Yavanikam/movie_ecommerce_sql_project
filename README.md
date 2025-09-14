Movie E-commerce (SQL Project)

📌 Overview
This is a small learning project I built to practice and understand the core concepts of SQL and relational databases.  
The project models a simple movie e-commerce store where users can register, browse movies, and place orders.  

👉 Note: All the data used here is fake and randomly generated, created only for learning purposes.

🗂️ Database Schema
The database contains four main tables:

   users → stores customer details (with password hashing demo)  
   genres → movie categories (e.g., Action, Drama, Sci-Fi)  
   movies → movie catalog with price, stock, and genre  
   orders → tracks purchases by users, including quantity and total price  

Relationships  
- One user → many orders  
- One genre → many movies  
- One movie → many orders  

⚙️ Features
     Relational database design with foreign keys  
     Triggers 
     - Password hashing (SHA-256) before storing  
     - Auto-calculation of order total price  
     - Stock update after purchase  
     - Constraints
     - Prevent negative prices/stock  
     - Enforce valid years and quantities  
     Practice queries for analytics:  
      - Total revenue  
      - Top spending customers  
      - Best-selling movies  
      - Revenue by genre  
      - Monthly revenue trends  
      - Movies never ordered  

📊 Power BI Dashboard
I created a basic Power BI dashboard to visualise some of the SQL results.  
  - Card → Total revenue  
  - Bar chart → Revenue by genre  
  - Line chart → Revenue trend over time  
  - Table → Orders with customer details  

This was just exploratory; my main focus is SQL.

🚀 How to Run
   1. Clone this repository  
   2. Open the SQL scripts in your database (MySQL or similar)  
   3. Run in order:
   - '01_create_tables.sql'  
   - '02_insert_sample_data.sql'  
   - '03_triggers_and_constraints.sql' 
   - '04_queries.sql' 
   4. (Optional) Open the Power BI file to see the sample dashboard  

📖 Notes
   - This is not a production project — it’s only a small practice database.  
   - All data is fake and for learning purposes only.  
   - The goal was to understand:  
     - Database schema design  
     - Joins & aggregation queries  
     - Basic data visualisation  

✅ What I Learned
   - How to design and connect relational tables  
   - How to write queries to answer business questions  
   - How triggers enforce data integrity  
   - Basics of connecting SQL data into Power BI for reporting  

