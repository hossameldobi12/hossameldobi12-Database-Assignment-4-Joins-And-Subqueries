--Task 12 — Sections Filling Up

SELECT
    C.Title AS Course,
    S.SectionCode AS Section,
    S.Capacity,
    COUNT(*) AS [Seats Taken],
    S.Capacity - COUNT(*) AS [Seats Left],
    CAST(
        COUNT(*) * 100.0 / NULLIF(S.Capacity, 0)
        AS DECIMAL(10,2)
    ) AS [Occupancy %]
FROM [academic].[Courses] AS C
INNER JOIN [delivery].[Sections] AS S
    ON C.Id = S.CourseId
INNER JOIN [delivery].[Enrollments] AS E
    ON S.Id = E.SectionId
INNER JOIN [ref].[EnrollmentStatuses] AS ES
    ON E.EnrollmentStatusId = ES.Id
WHERE
    C.IsActive = 1
    AND ES.CountsTowardCapacity = 1
GROUP BY
    S.Id,
    C.Title,
    S.SectionCode,
    S.Capacity
HAVING COUNT(*) >= 20
ORDER BY
    [Occupancy %] DESC,
    Section ASC;



--test to check the wrong data
SELECT
    ES.Code,
    ES.Name,
    ES.CountsTowardCapacity,
    COUNT(*) AS Students
FROM [delivery].[Enrollments] AS E
INNER JOIN [ref].[EnrollmentStatuses] AS ES
    ON E.EnrollmentStatusId = ES.Id
WHERE E.SectionId = 301
GROUP BY
    ES.Code,
    ES.Name,
    ES.CountsTowardCapacity;





