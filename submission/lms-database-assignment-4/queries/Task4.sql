-- Task 4 — The Content Backlog

SELECT
    C.Code,
    C.Title AS Course,
    C.CreditHours AS [Credit Hours],
    C.Price
FROM [academic].[Courses] AS C
LEFT JOIN [content].[CourseModules] AS CM
    ON C.Id = CM.CourseId
WHERE
    C.IsActive = 1
    AND CM.CourseId IS NULL
ORDER BY
    C.CreditHours DESC,
    C.Title ASC;