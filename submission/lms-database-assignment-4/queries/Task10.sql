-- Task 10 — Who Teaches What

SELECT
    IP.EmployeeNumber AS [Employee No],
    U.FirstName + ' ' + U.LastName AS Instructor,
    IP.AcademicTitle AS Title,
    C.Title AS Course,
    S.SectionCode AS Section,
    DATEDIFF(MONTH, IP.HireDate, SYSUTCDATETIME()) AS [Months of Service],
    CASE
        WHEN SI.IsPrimary = 1 THEN 'Lead Instructor'
        ELSE 'Supporting Instructor'
    END AS Responsibility
FROM [identity].[InstructorProfiles] AS IP
INNER JOIN [identity].[Users] AS U
    ON IP.UserId = U.Id
INNER JOIN [delivery].[SectionInstructors] AS SI
    ON IP.Id = SI.InstructorId
INNER JOIN [delivery].[Sections] AS S
    ON SI.SectionId = S.Id
INNER JOIN [academic].[Courses] AS C
    ON S.CourseId = C.Id
ORDER BY
    IP.HireDate ASC,
    Instructor ASC;