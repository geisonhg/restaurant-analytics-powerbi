### **Restaurant Performance Dashboard (SQL Server + Power BI)**



**Overview**

I built this project to practice end-to-end data analysis using a realistic restaurant scenario.



In this project, I analyze restaurant sales, tips, payment methods, and staff performance using SQL Server and Power BI.

The main goal was not only to track revenue, but also to evaluate staff performance in a fair way.





**Business Questions**



Some of the questions I wanted to answer were:



* How do total sales evolve over time?
* Which payment methods generate more revenue?
* How does staff performance change when sales are normalized by hours worked?
* Does higher sales volume always lead to higher tip percentages?





**Tools \& Technologies**

* SQL Server Express
* Power BI Desktop
* DAX
* CSV / Excel





**Data Model**

The data model is based on three main tables:



* Sales – transaction-level data (sales amount, tips, payment method)
* Shifts – hours worked per shift
* Staff – staff member information



Sales are linked to shifts, and shifts are linked to staff, allowing analysis at both transactional and staff levels.





**Key Metrics**



* Total Sales
* Total Tips
* Tip Percentage
* Average Ticket
* Sales per Hour



I added Sales per Hour as an efficiency metric to make staff comparisons more meaningful, especially when staff worked different numbers of hours.



#### **Dashboard Pages**
    
   ### Overview
![Overview](dashboard/overview.png)

### Staff Performance
![Staff Performance](dashboard/staff_performance.png)                                              

**Overview**

* KPI cards showing overall performance
* Daily sales trend
* Sales by payment method





**Staff Performance**

* Tip percentage by staff member
* Performance summary table
* Sales per hour and total hours worked
* Date slicer for interactive analysis





**Key Insights**

* Staff with higher total sales do not always have the highest tip percentage.
* Normalizing sales by hours worked gives a clearer picture of staff efficiency.
* Card payments represent most of the total revenue in the analyzed period.





**Future Improvements**

* Analyze a longer time period
* Add forecasting or trend analysis
* Extend the project using Python for deeper exploration









**Author**

**Geison Herrera**

Aspiring Data Analyst | SQL | Power BI | Python

