
USE Borderless;

SELECT 
	H.ID,
    H.FirstLastName, 
	H.Father, 
	H.Mother, 
    H.Mobile,
	H.[BirthDate ],
    -- Age Calculation
    DATEDIFF(YEAR, H.[BirthDate ], GETDATE()) - 
    CASE 
        WHEN (MONTH(H.[BirthDate ]) > MONTH(GETDATE())) OR 
             (MONTH(H.[BirthDate ]) = MONTH(GETDATE()) AND DAY(H.[BirthDate ]) > DAY(GETDATE())) 
        THEN 1 
        ELSE 0 
    END AS Age,
    CASE 
        WHEN H.gender = 1 THEN N'ذكر' 
        WHEN H.gender = 0 THEN N'أنثى' 
        ELSE 'Unknown' 
    END AS GenderLabel,
    BS.BenefStatus,
    H.dateofregister,
	H.CurrentAdd,
	H.PreAdd,
	city.admin1Name_ar AS City,
    area.admin2Name_ar AS Area,
    SubArea.admin3Name_ar AS SubArea,
    community.admin4Name_ar AS Community,
    neighborhood.neibourhoodName_ar AS neighborhood
FROM dbo.Beneficiary H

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

LEFT JOIN dbo.BeneficiaryStatus BS
    ON H.BeneficiaryStatus = BS.Id
where 
    dateofregister > '2026-01-01'
    AND 
    CenterID = 7
    AND 
    BeneficiaryStatus= 4
    AND [BirthDate ] BETWEEN '2013-07-15' AND '2018-07-01'
;