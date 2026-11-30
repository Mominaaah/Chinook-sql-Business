
# Chinook SQL Business Insights & AI Summary Layer

### A Collaborative SQL, Data Analytics & Business Intelligence Capstone Project

**CIRCLE x DataCamp Women Fellowship | Team 2**

---

## 1. Project Overview

The Chinook SQL Business Insights & AI Summary Layer is a collaborative data analytics project that explores the business operations of a digital music store using the Chinook relational database.

The project focuses on understanding how business data can be transformed into meaningful insights through database exploration, SQL-based data preparation, core business analysis, advanced analytical queries, and AI-assisted insight summarization.

The team worked across different stages of the analytical process, from understanding the database structure and preparing data to answering business questions and translating query results into understandable business insights.

Rather than focusing only on writing SQL queries, this project demonstrates how different analytical components can work together to support business understanding and decision-making.

### Project Information

| Attribute | Details |
|---|---|
| Project Name | Chinook SQL Business Insights & AI Summary Layer |
| Program | CIRCLE x DataCamp Women Fellowship |
| Team | Team 2 |
| Project Type | Collaborative Data Analytics Capstone |
| Business Domain | Digital Music Retail |
| Dataset | Chinook Database |
| Primary Technology | SQL |
| Additional Tools | Excel, Word, AI-assisted summarization |
| Main Focus | Data Preparation, SQL Analytics, Business Insights |

---

## 2. Problem Statement

Businesses collect transactional data about customers, products, purchases, employees, and revenue. However, having access to data does not automatically provide an understanding of business performance.

Raw database records often require preparation, transformation, and analysis before they can answer important business questions.

Additionally, SQL query results may be difficult for non-technical stakeholders to interpret without clear explanations.

This project addresses these challenges through a structured analytical workflow:

- Understanding the database and its relationships.
- Preparing and standardizing data for analysis.
- Writing SQL queries to answer business questions.
- Identifying business patterns and performance indicators.
- Interpreting analytical results.
- Communicating findings through an AI Summary Layer approach.

The overall objective is to demonstrate how structured data analysis can help transform transactional information into understandable business knowledge.

---

## 3. Project Objectives

The main objectives are:

1. Explore and understand the Chinook relational database.
2. Document database tables, columns, and relationships.
3. Examine the relationships between customers, invoices, tracks, albums, artists, and genres.
4. Apply SQL-based data cleaning and standardization.
5. Create derived fields to support additional analysis.
6. Develop core business queries to answer practical business questions.
7. Perform advanced SQL analysis to investigate business performance.
8. Analyze revenue, customer purchasing behavior, artist performance, genre preferences, and sales trends.
9. Interpret query results and identify important business findings.
10. Develop an AI Summary Layer approach for communicating analytical results in plain English.
11. Validate generated summaries against the original SQL outputs.

---

## 4. Dataset Description: Chinook Database

The Chinook database represents a digital music store and provides relational data about its business operations.

It contains information about customers, employees, invoices, music tracks, artists, albums, genres, media formats, and playlists.

### Main Database Entities

| Table / Entity | Business Information |
|---|---|
| Customer | Customer details and geographical information |
| Employee | Employee information and reporting relationships |
| Invoice | Customer purchase transactions |
| InvoiceLine | Individual items included in invoices |
| Track | Music track information |
| Album | Album details |
| Artist | Artist information |
| Genre | Music genre classifications |
| MediaType | Available media formats |
| Playlist | Music playlists |
| PlaylistTrack | Relationships between playlists and tracks |

These related tables provide a foundation for investigating business performance from different perspectives.

### Database Documentation

The `schema/` directory contains:

- Database schema documentation.
- Entity Relationship Diagram (ERD).
- Table and relationship overview.

The ERD helps explain how information is connected across the database and supports the development of accurate SQL joins.

---

## 5. Project Methodology & Analytical Workflow

The project follows a structured workflow in which each stage contributes to the final analytical outputs.

### Stage 1: Database Exploration

The team explored the Chinook database to understand its structure and business entities.

Activities included:

- Reviewing available tables.
- Identifying relevant columns.
- Understanding primary and foreign key relationships.
- Examining how transactional records connect with customers and products.
- Documenting the database schema.

**Output:** Database documentation and ERD.

### Stage 2: Data Cleaning & Preparation

Data preparation focused on improving consistency and creating additional fields for analysis.

Activities included:

- Standardizing text values.
- Cleaning customer name fields.
- Handling date-related transformations.
- Working with missing values where appropriate.
- Creating calculated attributes.
- Preparing data for analytical queries.

**Output:** SQL data-cleaning scripts and a data preparation report.

### Stage 3: Core Business SQL Analysis

The team developed business-focused queries to investigate important questions about the music store.

Analysis areas included:

- Revenue by country.
- Genre revenue contribution.
- Artist sales performance.
- Customer spending.
- Sales representative performance.
- Revenue trends.
- Unsold tracks.

**Output:** Core SQL scripts and organized query results.

### Stage 4: Advanced SQL Analysis

Advanced queries explored deeper business patterns and relationships.

The analysis included:

- Revenue contribution and ranking.
- Cumulative monthly revenue.
- Month-over-month revenue momentum.
- Media format performance.
- Unsold track identification.
- Regional genre preferences.

**Output:** Advanced SQL queries and executive-level analytical results.

### Stage 5: AI Summary Layer

The AI Summary Layer focuses on converting verified query results into readable business explanations.

It is intended to bridge the gap between technical SQL outputs and business understanding.

**Output:** Integrated AI Summary Layer documentation and an insight communication framework.

### Stage 6: Validation & Interpretation

The final analytical stage emphasizes the importance of checking findings against the original query results.

Validation considerations include:

- Confirming numerical values.
- Checking revenue calculations.
- Ensuring percentages use the correct denominators.
- Confirming that summaries reflect actual query outputs.
- Separating evidence-based findings from possible explanations.
- Avoiding unsupported business recommendations.

---

## 6. Data Cleaning & Derived Fields

Data preparation is an important component of the project because analytical results depend on consistent and usable data.

SQL transformations were applied to selected fields to improve consistency and support additional analysis.

### SQL Functions and Techniques

| Function / Technique | Application |
|---|---|
| TRIM | Removing unnecessary spaces |
| LOWER | Standardizing text casing |
| DATE | Working with date values |
| STRFTIME | Extracting and formatting date components |
| COALESCE | Providing alternative values for NULL fields |
| CASE WHEN | Applying conditional logic |
| CAST | Converting data types |
| ROUND | Controlling numerical precision |
| JULIANDAY | Calculating differences between dates |
| LEFT JOIN | Combining related tables while retaining unmatched records |
| GROUP BY | Organizing records into analytical groups |
| ORDER BY | Sorting analytical results |

### Derived Fields

The project included calculated attributes such as:

- Formatted customer names.
- Standardized date-related values.
- Days since the last purchase.

These fields can support customer-level analysis and make business information easier to interpret.

**Relevant resources:**

- `Results/Momina_Data_Cleaning_Derived_Fields.sql`
- `AI Summary/Data Cleaning and Derived Fields Report.docx`

---

## 7. Core Business SQL Analysis

The core SQL analysis focused on answering practical questions about the performance of the Chinook music store.

The queries use relational joins, aggregations, filtering, grouping, and sorting to extract business information from multiple tables.

### Business Questions Explored

| Business Area | Analytical Question |
|---|---|
| Revenue Analysis | Which countries generate the most revenue? |
| Genre Analysis | Which music genres contribute the most revenue? |
| Artist Analysis | Which artists generate the highest sales? |
| Customer Analysis | Which customers contribute the most revenue? |
| Employee Analysis | How does sales performance vary across sales representatives? |
| Time Analysis | How does revenue change over time? |
| Product Analysis | Which tracks have never been purchased? |

### Reported Business Findings

The following findings were reported from the team's core query analysis.

| Metric | Reported Result |
|---|---|
| Highest Revenue Country | USA — $523.06 |
| Second Revenue Country | Canada — $303.96 |
| Leading Genre | Rock — approximately 35.5% of revenue |
| Top-Selling Artist | Iron Maiden — $138.60 |
| Sales Representative Finding | Jane Peacock's customers generated $833.04 |
| Annual Revenue Trend | Broadly flat from 2009 to 2013, approximately $450–$480 per year |
| Unsold Tracks | 1,519 out of 3,503 tracks, approximately 43% |

**Interpretation:**

These results provide an initial picture of revenue distribution, music preferences, artist performance, customer spending, and product sales.

For example, the reported percentage of unsold tracks provides an opportunity to investigate catalog performance and product visibility.

All reported metrics should be reconciled with the final query outputs before being used in external reporting.

---

## 8. Advanced SQL Analysis

The advanced SQL work explores business performance beyond basic aggregations.

It focuses on revenue patterns, rankings, time-based analysis, product performance, and geographical preferences.

### Advanced Query Inventory

| Query ID | Analysis | Business Purpose |
|---|---|---|
| A1 | Genre Revenue Contribution | Understand the contribution of each genre to total revenue. |
| A2 | Top-Earning Artist Ranking | Identify artists with the highest revenue. |
| A3 | Cumulative Monthly Revenue | Understand how revenue accumulates over time. |
| A4 | Month-over-Month Revenue Momentum | Examine changes in monthly revenue. |
| A5 | Media Format Performance | Compare sales performance across media formats. |
| A6 | Unsold Tracks | Identify tracks without recorded sales. |
| A7 | Regional Genre Preferences | Explore genre preferences across geographical regions. |

### Analytical Techniques

- Multi-table JOIN operations.
- Aggregate functions.
- Revenue calculations.
- Ranking and ordering.
- Cumulative calculations.
- Month-over-month comparisons.
- Grouped geographical analysis.
- Product-level performance analysis.

These queries help connect transactional records with broader business questions.

**Relevant resources:**

- `Results/ADV SQL QUERIES.txt`
- `Results/Executive Management Advanced Queries`

---

## 9. AI Summary Layer

### Purpose

The AI Summary Layer is designed to translate analytical query results into understandable business insights.

Traditional SQL queries return structured data. However, stakeholders may need additional explanations to understand what the results indicate and why they matter.

The AI Summary Layer is intended to transform verified query outputs into concise, readable, and evidence-based summaries.

### Main Responsibilities

- Summarize analytical findings.
- Explain business trends in plain English.
- Highlight significant performance indicators.
- Identify patterns across analytical results.
- Explain the potential business relevance of findings.
- Suggest areas for further investigation.
- Maintain consistency between numerical evidence and generated explanations.

### Proposed Insight Structure

Each summarized insight should include:

| Component | Description |
|---|---|
| Business Question | What business problem does the query address? |
| SQL Evidence | What results did the query return? |
| Key Finding | What is the most important observation? |
| Business Interpretation | What does the result indicate? |
| Potential Action | What could the business investigate next? |
| Validation | Does the summary accurately represent the SQL output? |

### Example of an AI-Assisted Business Insight

**SQL Finding:** Approximately 43% of the tracks had never been sold.

**Business Interpretation:** A considerable portion of the music catalog had no recorded sales in the analyzed dataset.

**Potential Business Opportunity:** The business could investigate product visibility, customer demand, and promotional opportunities for these tracks.

**Validation:** The track count and percentage must be checked against the source SQL query.

### Reliability and Validation Principles

The AI Summary Layer should:

- Use actual query results as its evidence.
- Preserve the original numerical values.
- Avoid generating unsupported statistics.
- Distinguish observed results from assumptions.
- Avoid presenting possible explanations as proven causes.
- Keep each insight traceable to its source query.

**Documentation:** `AI Summary/Team2_Integrated_AI_Summary_Layer_Report.docx`

*This section documents the AI Summary Layer approach. It should not be interpreted as a deployed AI application unless an implementation is added to the repository.*

---

## 10. Team Members & Individual Contributions

This capstone was developed collaboratively by four team members, with responsibilities divided across database management, SQL analysis, data preparation, and insight communication.

Each member contributed to a different stage of the analytical workflow.

### 1. Ramsha Riaz — Database Setup & Advanced SQL Analysis

**Primary Role:** Database and Advanced Query Development

Responsibilities:

- Worked on the database setup.
- Prepared database schema documentation.
- Explored the structure of the Chinook database.
- Worked on the relationships between database tables.
- Developed advanced SQL queries for business analysis.
- Investigated genre revenue contribution.
- Analyzed artist revenue rankings.
- Explored cumulative monthly revenue.
- Examined month-over-month revenue momentum.
- Analyzed media format performance.
- Investigated unsold tracks.
- Explored regional genre preferences.

**Main Contribution:** Established the database understanding and advanced SQL analysis foundation for the project.

### 2. Noor Fatima Azeem — Core Business SQL Analysis

**Primary Role:** Core Business Queries

Responsibilities:

- Identified practical business questions.
- Developed SQL queries to answer business questions.
- Used multi-table joins to connect relevant business entities.
- Applied aggregations and grouping to calculate business metrics.
- Tested queries against the database.
- Organized query results for team review.
- Documented the results in a structured spreadsheet.
- Shared SQL scripts and analytical outputs with the team.

**Main Contribution:** Developed the core business analysis that helped identify revenue patterns, customer spending, genre performance, artist sales, and unsold products.

### 3. Momina Ramzan — Data Cleaning & Derived Fields

**Primary Role:** SQL Data Preparation and Transformation

Responsibilities:

- Worked on SQL-based data cleaning.
- Standardized selected text fields.
- Applied text transformations using TRIM and LOWER.
- Worked with date-related transformations.
- Used STRFTIME and DATE for date handling.
- Applied COALESCE and conditional CASE WHEN logic.
- Used CAST for data type transformations.
- Applied JULIANDAY for date difference calculations.
- Created calculated attributes such as days since the last purchase.
- Prepared a data cleaning and derived fields report.
- Documented the SQL transformations used in the project.

**Main Contribution:** Prepared and transformed selected data fields to support more consistent analysis and additional business insights.

### 4. Mamoon Naveed — AI Summary Layer & Insight Validation

**Primary Role:** AI-Assisted Business Insight Summarization

Responsibilities:

- Worked on the AI Summary Layer workstream.
- Used analytical query outputs as the basis for business summaries.
- Focused on translating technical results into understandable explanations.
- Reviewed findings for consistency with the original SQL results.
- Considered the business relevance of analytical observations.
- Worked on communicating insights in a structured format.
- Emphasized fact-checking and evidence-based summaries.

**Main Contribution:** Focused on the communication and interpretation layer that connects SQL analysis with business understanding.

### Team Collaboration

The project combines four complementary workstreams:

| Workstream | Responsible Member |
|---|---|
| Database Setup & Schema Documentation | Ramsha Riaz |
| Core Business SQL Queries | Noor Fatima Azeem |
| Data Cleaning & Derived Fields | Momina Ramzan |
| AI Summary Layer & Fact-Checking | Mamoon Naveed |

Together, these contributions form the overall project workflow, from database exploration to business insight communication.

---

## 11. Repository Structure

The repository is organized to make project resources easy to locate, understand, and review.

```text
Chinook-SQL-Business-Insights-AI-Summary/
│
├── README.md
│
├── schema/
│   ├── Chinook Database - Table Schema & Overview.docx
│   └── Chinook_ERD.png
│
├── database/
│   └── [Chinook database file]
│
├── Results/
│   ├── ADV SQL QUERIES.txt
│   ├── Executive Management Advanced Queries
│   ├── Momina_Data_Cleaning_Derived_Fields.sql
│   ├── noor_core_queries.sql
│   └── SQL Queries.xlsx
│
└── AI Summary/
    ├── Data Cleaning and Derived Fields Report.docx
    └── Team2_Integrated_AI_Summary_Layer_Report.docx
```

The structure reflects the planned organization of the shared project files. Actual filenames and extensions should match the files uploaded.

---

## 12. How to Explore the Repository

Visitors can explore the project in the following order:

| Step | Directory / File | What to Explore |
|---|---|---|
| 1 | `README.md` | Understand the project objectives and workflow. |
| 2 | `schema/` | Review database documentation and ERD. |
| 3 | `database/` | Explore the database resource, subject to access and setup requirements. |
| 4 | `Results/` | Review core queries, advanced SQL, data cleaning, and query results. |
| 5 | `AI Summary/` | Explore the insight summarization and documentation reports. |

---

## 13. Key Learning Outcomes

The project provided practical experience in:

### Database Management
- Understanding relational database structures.
- Exploring database schemas.
- Identifying primary and foreign key relationships.
- Understanding relationships across business entities.

### SQL & Data Preparation
- Writing multi-table SQL queries.
- Cleaning and standardizing data.
- Working with NULL values.
- Applying date transformations.
- Creating derived fields.
- Using aggregate functions and conditional logic.

### Business Analytics
- Analyzing revenue distribution.
- Understanding customer spending.
- Identifying top-performing artists.
- Exploring genre preferences.
- Investigating product performance.
- Examining time-based revenue patterns.

### AI & Business Communication
- Translating SQL results into plain-English summaries.
- Communicating analytical findings.
- Understanding evidence-based insight generation.
- Fact-checking generated interpretations.
- Recognizing the importance of traceability and accuracy.

### Collaboration
- Dividing responsibilities across project workstreams.
- Sharing SQL scripts and analytical results.
- Documenting individual contributions.
- Combining multiple analytical outputs into one project.

---

## 14. Future Improvements

The project provides a foundation that can be extended through additional analytical and technical development.

Potential improvements include:

1. Developing an interactive Power BI dashboard.
2. Creating visualizations for revenue and customer performance.
3. Automating SQL query execution and result exports.
4. Building an implemented AI summarization workflow.
5. Connecting validated SQL outputs to an AI model.
6. Developing automated fact-checking and consistency checks.
7. Creating a business-facing executive reporting interface.
8. Expanding the analysis with additional customer and product performance metrics.

These improvements would extend the project from a SQL-focused analytical capstone toward a more integrated business intelligence solution.

---

## 15. Acknowledgements

This project was completed as part of the **CIRCLE x DataCamp Women Fellowship**.

We acknowledge the fellowship for providing an opportunity to apply SQL, data analytics, business problem-solving, and collaborative project development skills to a practical business database.

We also acknowledge the Chinook sample database as the foundation for the team's business analysis.

---

## 16. Project Credits

**Project:** Chinook SQL Business Insights & AI Summary Layer

**Program:** CIRCLE x DataCamp Women Fellowship

**Team:** Team 2

**Team Members:**
- Ramsha Riaz
- Noor Fatima Azeem
- Momina Ramzan
- Mamoon Naveed

**Project Domain:** Data Analytics & Business Intelligence

**Primary Language:** SQL

**Dataset:** Chinook Database

---

*This repository documents the team's collaborative work, analytical queries, data preparation, business findings, and AI-assisted insight summarization approach.*
