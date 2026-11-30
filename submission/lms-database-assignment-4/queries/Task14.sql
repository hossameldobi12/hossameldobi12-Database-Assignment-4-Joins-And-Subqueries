--Task 14 — The Monthly Dashboard

SELECT
    YEAR(E.EnrolledAtUtc) AS [Year],
    MONTH(E.EnrolledAtUtc) AS [Month #],
    DATENAME(MONTH, E.EnrolledAtUtc) AS [Month],
    COUNT(*) AS Enrollments,
    COUNT(DISTINCT E.StudentId) AS Students,
    COUNT(DISTINCT S.CourseId) AS Courses
FROM [delivery].[Enrollments] AS E
INNER JOIN [delivery].[Sections] AS S
    ON E.SectionId = S.Id
WHERE
    E.EnrolledAtUtc >= DATEFROMPARTS(YEAR(SYSUTCDATETIME()), 1, 1)
    AND E.EnrolledAtUtc < DATEFROMPARTS(YEAR(SYSUTCDATETIME()) + 1, 1, 1)
GROUP BY
    YEAR(E.EnrolledAtUtc),
    MONTH(E.EnrolledAtUtc),
    DATENAME(MONTH, E.EnrolledAtUtc)
HAVING COUNT(*) >= 20
ORDER BY
    [Year] ASC,
    [Month #] ASC;