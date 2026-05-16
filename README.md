# Data Cleaning in SQL - Nashville Housing Dataset

## 📌 Project Overview
This project focuses on cleaning and standardizing a raw housing dataset containing over 56,000 rows of Nashville housing data. Using **PostgreSQL**, I performed various data transformation and cleaning techniques to make the dataset reliable and ready for data analysis or visualization.

---

## 🛠️ Key Data Cleaning Steps Implemented

### 1. Standardizing Date Format
* **Problem:** The original `SaleDate` column was in a messy format containing both dates and timestamp text.
* **Solution:** Created a new `SaleDateConverted` column with the proper `DATE` data type and populated it using casting techniques (`::date`).

### 2. Populating Missing Property Addresses
* **Problem:** Several rows had missing (`NULL`) values in the `PropertyAddress` column, even though they shared identical `ParcelID`s with other rows.
* **Solution:** Used a **Self-Join** technique to match identical `ParcelID`s with different `UniqueID`s and populated the missing addresses dynamically.

### 3. Splitting Address Components (Address & City)
* **Problem:** The `PropertyAddress` column contained the complete street address and city combined in a single string separated by commas.
* **Solution:** Utilized the `SPLIT_PART()` and `TRIM()` functions to break down the full address into two distinct, structured columns: `PropertySplitAddress` and `PropertySplitCity`.

### 4. Harmonizing Categorical Data ('Sold As Vacant')
* **Problem:** The `SoldAsVacant` column was inconsistent, containing values like 'Y', 'N', 'Yes', and 'No'.
* **Solution:** Wrote a `CASE WHEN` statement to convert all shorthand 'Y' and 'N' entries into unified 'Yes' and 'No' responses for standard consistency.

### 5. Identifying and Removing Duplicates
* **Problem:** Duplicate records existed across key fields such as `ParcelID`, `PropertyAddress`, `SalePrice`, and `SaleDateConverted`.
* **Solution:** Implemented **Window Functions (`ROW_NUMBER()`)** inside a filter query to detect duplicate rows and safely removed them from the dataset based on unique row identifiers.

### 6. Removing Unused Columns
* **Problem:** Retaining unformatted, redundant, and obsolete columns after transformation increases clutter.
* **Solution:** Cleared up database storage and enhanced performance by permanently dropping the raw `PropertyAddress`, `SaleDate`, `OwnerAddress`, and `TaxDistrict` columns using `ALTER TABLE ... DROP COLUMN`.

---

## 💻 Tech Stack Used
* **Database Engine:** PostgreSQL
* **SQL Editor:** DBeaver
* **Key Functions & Concepts:** CTE (Common Table Expressions), Self-Joins, Window Functions (`ROW_NUMBER() OVER PARTITION BY`), String Functions (`SPLIT_PART`, `TRIM`), Case Statements, DDL & DML Commands.

---

## 🚀 How to Run the Queries
1. Import the raw Nashville Housing dataset into your PostgreSQL database.
2. Open the `data cleaning project.sql` file in your preferred SQL client (e.g., DBeaver, pgAdmin).
3. Execute the queries sequentially to see the step-by-step transformations.
