--Task 11 — Passed or Failed?

SELECT
    SP.StudentNumber AS [Student No],
    U.FirstName + ' ' + U.LastName AS Name,
    C.Code,
    C.Title AS Course,
    S.SectionCode AS Section,
    C.PassingScore AS [Pass Mark],
    E.FinalScore AS Score,
    E.FinalScore - C.PassingScore AS Difference,
    CASE
        WHEN E.FinalScore IS NULL THEN 'Pending'
        WHEN E.FinalScore >= C.PassingScore THEN 'Passed'
        ELSE 'Failed'
    END AS Result
FROM [delivery].[Enrollments] AS E
INNER JOIN [identity].[StudentProfiles] AS SP
    ON E.StudentId = SP.Id
INNER JOIN [identity].[Users] AS U
    ON SP.UserId = U.Id
INNER JOIN [delivery].[Sections] AS S
    ON E.SectionId = S.Id
INNER JOIN [academic].[Courses] AS C
    ON S.CourseId = C.Id
ORDER BY
    C.Code ASC,
    E.FinalScore DESC;