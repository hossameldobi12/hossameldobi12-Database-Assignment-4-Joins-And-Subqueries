-- Task 7 — The Timetable

SELECT 
    C.Title AS Course,
    C.Code + '-' + S.SectionCode AS Section,
    A.Name AS Term,
    S.Capacity AS Seats,
    DATEDIFF(DAY, A.StartDate, A.EndDate) AS [Term Length (days)]

FROM [academic].[Courses] AS C
INNER JOIN [delivery].[Sections] AS S
    ON S.CourseId = C.Id
INNER JOIN [delivery].[AcademicTerms] AS A
    ON S.TermId = A.Id
WHERE C.IsActive = 1
ORDER BY
    A.StartDate DESC,
    Section ASC;