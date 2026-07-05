# Query: Household Weakness and Family Composition Analysis

## Description
This query provides a comprehensive profile of households registered after January 1, 2025. It integrates demographic information, geographic data, and, crucially, maps any recorded vulnerabilities (weakness points and categories) for both the head of the household and their dependents.

## Parameters
* **Filter Condition:** `MainID = 0` (identifies primary household heads).
* **Date Filter:** Registrations after `2025-01-01`.
* **Center Filter:** Currently inactive (commented out), allowing for global or site-specific analysis.

## Key Data Insights
* **Family Composition:** Uses a Common Table Expression (CTE) to calculate total family size by joining members linked via `MainID`.
* **Vulnerability Mapping:** Joins the `BeneficiaryWeaknsPoints` table to retrieve specific vulnerability types, descriptions, and categories for members associated with the household.
* **Demographics:** Includes housing type, career status, gender, and contact details for the household head.
* **Geographic Mapping:** Resolves location codes to readable Arabic labels (City, Area, SubArea, Community, Neighborhood).

## Technical Details
* **Database:** `BorderLess`
* **CTEs Used:**
    * `FamilyMembers`: Recursively/logically relates household heads to dependents.
    * `FamilyCount`: Aggregates dependents to calculate the final `FamilyCount` (sum of members + 1 head).
* **Joins:** Extensive `LEFT JOIN` operations are used to ensure that even beneficiaries without specific recorded weaknesses or career data are still included in the report.

## Column Summary
| Column | Description |
| :--- | :--- |
| `Full Name` | Head of household name |
| `register_at` | Registration timestamp |
| `Beneficiary Status` | Status of the household head |
| `FamilyCount` | Total count of individuals in the household |
| `weakness point` | Specific vulnerability identifier |
| `weakness description`| Qualitative detail regarding the vulnerability |
| `Category` | Classification of the vulnerability |

## Notes
* The `ISNULL` functions are employed to ensure that missing data (e.g., no recorded weakness) defaults to "No Weakness" or "No Category" for better readability in reporting tools.
* Ensure that the `CenterID` filter is uncommented if you need to restrict output to a specific facility.