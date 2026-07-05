
USE BorderLess;

WITH FamilyMembers AS (
    SELECT H.Id AS HouseholdID, H.Id AS MemberID
    FROM dbo.Beneficiary H
    WHERE H.MainID = 0

    UNION ALL

    SELECT F.MainID AS HouseholdID, F.Id AS MemberID
    FROM dbo.Beneficiary F
    WHERE F.MainID <> 0
),

FamilyCount AS (
    SELECT MainID AS HouseholdID, COUNT(*) AS FamilyCount
    FROM dbo.Beneficiary
    WHERE MainID <> 0
    GROUP BY MainID
)

SELECT 
    H.FirstLastName AS 'Full Name',
    H.dateofregister AS register_at,
    H.[BirthDate ] AS DOP,
    BS.benefStatus AS 'Beneficiary Status',
    C.CenterName,
    CASE 
        WHEN H.gender = 1 THEN 'Male'
        ELSE 'Female'
    END AS gender,
    city.admin1Name_ar AS City,
    area.admin2Name_ar AS Area,
    SubArea.admin3Name_ar AS SubArea,
    community.admin4Name_ar AS Community,
    neighborhood.neibourhoodName_ar AS neighborhood,
    H.CurrentAdd,
    LS.type AS 'Housing Type',
    H.Mobile,
    CR.careerName,
    

    -- ✅ Weakness (short code)
    ISNULL(WP.weakpoint, 'No Weakness') AS 'weakness point',

    -- ✅ Weakness description (NEW)
    ISNULL(WP.Descreption , 'No Description') AS 'weakness description',

    -- Optional: category
    ISNULL(WC.weakensCat, 'No Category') AS Category,

    ISNULL(FC.FamilyCount, 0) + 1 AS FamilyCount

FROM dbo.Beneficiary H  

LEFT JOIN FamilyMembers FM
    ON FM.HouseholdID = H.Id

LEFT JOIN dbo.BeneficiaryWeaknsPoints BWP
    ON BWP.BenefID = FM.MemberID

LEFT JOIN dbo.weaknspoints WP
    ON WP.Id = BWP.WeaknesPoint

LEFT JOIN dbo.weakensCategory WC
    ON WC.Id = BWP.WeaknsCat

LEFT JOIN FamilyCount FC
    ON FC.HouseholdID = H.Id

INNER JOIN dbo.Center C
    ON H.CenterID = C.Id

INNER JOIN dbo.BeneficiaryStatus BS
    ON H.BeneficiaryStatus = BS.Id

LEFT JOIN dbo.LivingType LS
    ON H.CurrentLivingType = LS.Id

LEFT JOIN dbo.career CR
    ON H.CurrentWork = CR.Id

LEFT JOIN dbo.PW4Cities city
    ON H.PW4City = city.admin1Pcode

LEFT JOIN dbo.PW4Areas area
    ON H.PW4Area = area.admin2Pcode

LEFT JOIN dbo.PW4SubAreas SubArea
    ON H.PW4SubArea = SubArea.admin3Pcode

LEFT JOIN dbo.PW4Community community
    ON H.PW4Community = community.admin4pcode2

LEFT JOIN dbo.neighborhood neighborhood
    ON H.neighborhood = neighborhood.neibourhoodPcode2

WHERE
    H.MainID = 0
    --AND H.CenterID = 9
    AND H.dateofregister > '2025-01-01';