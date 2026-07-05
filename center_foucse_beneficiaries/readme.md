# Query: All household -Alqusir- 1-1-2025-1-7-2026

## Description
This query retrieves a comprehensive list of registered households within the Alqusir center, specifically targeting records registered after December 8, 2024. The output maps hierarchical administrative locations (City, Area, SubArea, Community, and Neighborhood) to the beneficiary records.

## Parameters
*   **CenterID:** 7 (Alqusir)
*   **MainID:** 0
*   **Date Filter:** Registrations after `2024-12-08`

## Data Columns
| Column | Description |
| :--- | :--- |
| `ID` | Unique Beneficiary ID |
| `FirstLastName` | Full name of the beneficiary |
| `Father/Mother` | Parent names for identification |
| `Mobile` | Contact information |
| `BirthDate` | Beneficiary date of birth |
| `BenefStatus` | Current status of the beneficiary |
| `FamilyMembers` | Count of family members |
| `dateofregister` | Date the record was created |
| `CurrentAdd/PreAdd` | Current and previous address details |
| `City/Area/SubArea/Community/neighborhood` | Normalized geographic/administrative labels |

## Technical Details
*   **Database:** `Borderless`
*   **Joins:** Uses `LEFT JOIN` across five administrative lookup tables (`PW4Cities`, `PW4Areas`, `PW4SubAreas`, `PW4Community`, and `neighborhood`) to resolve human-readable names from location codes.
*   **Status Join:** Joins with `dbo.BeneficiaryStatus` to retrieve the descriptive status of the beneficiary.

## Notes
*   Ensure that the `CenterID` and `MainID` filters align with the reporting requirements for the specific audit period.
*   The administrative hierarchy is based on standard `Pcode` mapping to ensure data consistency across the database.