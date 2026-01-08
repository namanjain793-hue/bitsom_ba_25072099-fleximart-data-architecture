# Part 2: NoSQL Database Analysis – FlexiMart

## Overview

This submission covers **Part 2: NoSQL Database Analysis** of the FlexiMart project.  
The objective of this part is to analyze the suitability of a NoSQL database for handling a highly diverse product catalog and to implement basic MongoDB operations.

Part 2 consists of:
- A theoretical justification for using MongoDB
- A practical MongoDB implementation using sample product data

---

## Task 2.1: NoSQL Justification Report 

The file `nosql_analysis.md` explains why a traditional relational database would face limitations in managing a dynamic product catalog and how MongoDB addresses these challenges.

The report covers:
- Limitations of RDBMS when handling products with different attributes
- Challenges caused by frequent schema changes
- Difficulties in storing nested data such as customer reviews
- Benefits of MongoDB including flexible schema, embedded documents, and horizontal scalability
- Trade-offs of using MongoDB compared to MySQL

This task is **purely theoretical** and does not require practical execution.

---

## Task 2.2: MongoDB Implementation 

The file `mongodb_operations.js` demonstrates MongoDB’s capabilities using a sample product catalog.

The following operations are implemented:
1. Loading product data from a JSON file into MongoDB
2. Querying electronics products under a specified price with field projection
3. Aggregation to calculate average product ratings from embedded reviews
4. Updating a product document by adding a new customer review
5. Aggregation to calculate average price and product count by category

Practical validation was performed using MongoDB Compass.  
Only the code and data files are required for submission.

---
_MongoDB operations validated and finalized._


