-- Task 8 — The Enrollment Register

SELECT
    SP.StudentNumber AS [Student No],
    U.FirstName + ' ' + U.LastName AS [Full Name],
    S.SectionCode AS Section,
    E.EnrolledAtUtc AS [Enrolled At (UTC)],
    E.FinalScore AS [Final Score],
    CASE
        WHEN E.FinalGrade IS NULL THEN 'Pending'
        ELSE E.FinalGrade
    END AS Grade
FROM [delivery].[Enrollments] AS E
INNER JOIN [identity].[StudentProfiles] AS SP
    ON E.StudentId = SP.Id
INNER JOIN [identity].[Users] AS U
    ON SP.UserId = U.Id
INNER JOIN [delivery].[Sections] AS S
    ON E.SectionId = S.Id
ORDER BY
    E.FinalScore DESC,
    SP.StudentNumber ASC;
