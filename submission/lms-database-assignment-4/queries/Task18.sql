--Task 18 — Each Department's Flagship

SELECT 
    D.Name AS Department,
    C.Code,
    'FLAGSHIP' AS Label,
    C.Title,
    C.Price
FROM [academic].[Courses] AS C
INNER JOIN [academic].[Departments] AS D
    ON C.DepartmentId = D.Id
WHERE
    C.IsActive = 1
    AND C.Price = (
        SELECT MAX(CC.Price)
        FROM [academic].[Courses] AS CC
        WHERE
            CC.IsActive = 1
            AND CC.DepartmentId = C.DepartmentId
    );