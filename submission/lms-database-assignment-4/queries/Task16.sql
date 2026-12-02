--Task 16 — The Two Heaviest Levels

SELECT
    C.Code,
    C.Title AS Course,
    C.CreditHours,
    C.Price
FROM [academic].[Courses] AS C
WHERE
    C.IsActive = 1
    AND C.CreditHours IN (
        SELECT DISTINCT TOP (2)
            CC.CreditHours
        FROM [academic].[Courses] AS CC
        WHERE CC.IsActive = 1
        ORDER BY CC.CreditHours DESC
    )
ORDER BY C.CreditHours DESC, C.Code ASC;