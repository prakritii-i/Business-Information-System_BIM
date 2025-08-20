# 📘 Business Information System (BIS) Practical Labs

This repository contains lab works completed as part of the **Business Information System (BIS)** subject.  
The labs cover topics ranging from **Python & SQL setup, regression analysis, clustering, ETL processes, automation with batch scripting, SQL stored procedures, and Power BI visualization**.  

---

## 🔰 Lab Works Overview

### **Lab Work 1: Installation of Python and MSSQL**
- **Objective**: Install Python, required libraries, and set up MSSQL for database operations.  
- **Tasks**:
  - Installed Python and added it to system PATH.
  - Installed **SQL Server Developer Edition** and **SSMS**.
  - Verified installation by importing Python libraries and connecting to SQL Server.  
- **Outcome**: Working Python + MSSQL environment for further labs.

---

### **Lab Work 2: Linear Regression for Predicting Profit and Transactions**
- **Objective**: Apply linear regression to predict **Profit** and **Transactions** from **Sales** data.  
- **Steps**:
  - Installed libraries: `pandas`, `scikit-learn`, `matplotlib`.
  - Loaded CSV dataset into Pandas DataFrame.
  - Built two regression models:
    - Profit ~ Sales
    - Transactions ~ Sales
  - Made predictions and visualized actual vs predicted values with scatter plots.
  - Saved updated dataset and plots.  
- **Outcome**: Understood predictive modeling and visualization using linear regression.

---

### **Lab Work 3: K-Means Clustering on Customer Sales Data**
- **Objective**: Use K-Means clustering to segment customers by **sales** and **profit**.  
- **Tasks**:
  - Preprocessed customer dataset.
  - Applied **K-Means clustering**.
  - Visualized customer segments with scatter plot.  
- **Discussion Points**:
  - How clusters can help improve customer engagement.
  - Effect of adding more features or changing `k`.  
- **Outcome**: Learned clustering for customer segmentation.

---

### **Lab Work 4: ETL of Excel Data into SQL Server**
- **Objective**: Extract, clean, load, and transform financial data from Excel into SQL Server.  
- **Steps**:
  - Downloaded monthly statistics Excel from [Nepal Rastra Bank](https://www.nrb.org.np/category/monthly-statistics/?department=bfr).
  - Installed libraries: `pandas`, `sqlalchemy`, `pyodbc`, `openpyxl`.
  - Read Excel sheets and appended data to SQL Server (`MonthlyStatistics` table).  
- **Learning Outcomes**:
  - Practical ETL pipeline using Python + SQL Server.
  - Foundation for automating monthly data imports.  

---

### **Lab Work 5: Automation with Batch Scripting**
- **Objective**: Automate application launch and service management using **batch files**.  
- **Features**:
  - Launch Chrome, SQL tools, and VS Code automatically.
  - Check status of `MSSQL$SQLEXPRESS` service and start if not running.
  - Navigate to and open **Lab 2** & **Lab 3** Python files.
  - Add Windows Task Scheduler job for automated execution.  
- **Outcome**: Hands-on experience with **automation** and **system scripting**.

---

### **Lab Work 6: SQL Stored Procedures for Aggregation & Reporting**
- **Objective**: Write queries for aggregation, filtering, unions, and ranking; automate with stored procedures.  
- **Tasks**:
  1. Total branches by province.
  2. Avg. population per branch.
  3. Identify inconsistent branch counts.
  4. Provinces with >100 branches.
  5. Provinces & districts with type labels.
  6. Districts with high branch counts in Class A / B.
  7. District with highest population in each province.
  8. Top 3 districts by number of branches.
  9. Number of districts & avg. population per province.
  10. Provinces with avg. branches per district >20.
  11. Combined stored procedure inserting into summary tables.  
- **Learning Outcomes**:
  - Advanced SQL queries with grouping, HAVING, UNION, ranking.
  - Automating reporting using stored procedures.
  - Scheduling query execution via SQL Server Agent.

---

### **Lab Work 7: Data Transformation & Visualization with Power BI**
- **Objective**: Create **interactive dashboards** by integrating Excel + SQL data into Power BI.  
- **Steps**:
  - Import Excel (Lab 4 data) and clean in Power Query.
  - Connect Power BI with SQL Server (Lab 6 summary tables).
  - Create calculated column `Branches_Per_100K`.
  - Build following visuals:
    - **Bar Chart**: Total branches by province.
    - **Pie Chart**: Class A, B, C distribution by province.
    - **Line Chart**: Population per branch trend.
    - **Map Chart**: Districts with total branches.
    - **Stacked Column**: Total branches vs population.  
- **Outcome**: Learned **data integration, cleaning, and visualization** using Power BI.

---

## ⚙️ Technologies Used
- **Programming**: Python (`pandas`, `scikit-learn`, `matplotlib`, `sqlalchemy`, `pyodbc`, `openpyxl`)  
- **Databases**: MSSQL Server, SQL Server Management Studio (SSMS)  
- **Automation**: Batch scripting, Windows Task Scheduler  
- **Data Visualization**: Power BI  
- **Tools**: Excel, GitHub  

---

## 📌 Learning Outcomes
By completing these labs, the following skills were developed:
- Setting up Python + MSSQL environment.
- Implementing **linear regression** and **clustering** in Python.
- Performing **ETL** operations into SQL Server.
- Automating tasks with batch files and schedulers.
- Writing advanced **SQL queries and stored procedures**.
- Creating dashboards and reports in **Power BI**.

---

## 🚀 How to Run
1. Clone the repository:
   ```bash
   git clone https://github.com/prakritii-i/Business-Information-System_BIM

2. Ensure Python and MSSQL are installed.

3. Install dependencies:

    ```bash
    pip install -r requirements.txt
4. Open individual lab folders/scripts for execution.