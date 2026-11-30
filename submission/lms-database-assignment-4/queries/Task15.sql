--Task 15 — The Premium Shelf



SELECT
    C.Code,
    'PREMIUM' AS Label,
    C.Title,
    C.Price
FROM [academic].[Courses] AS C
WHERE
    C.IsActive = 1
    AND C.Price > (
        SELECT AVG(CC.Price)
        FROM [academic].[Courses] AS CC
        WHERE CC.IsActive = 1
    );
                                  


