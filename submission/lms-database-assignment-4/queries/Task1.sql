--Task 1 The Course Store

SELECT TOP (6)
    C.Code,
    C.Title,
    D.Name AS Department,
    C.CreditHours,
    C.Price
FROM academic.Courses AS C
INNER JOIN academic.Departments AS D
    ON C.DepartmentId = D.Id
WHERE C.IsActive = 1
ORDER BY
    C.Price DESC,
    C.Code ASC;