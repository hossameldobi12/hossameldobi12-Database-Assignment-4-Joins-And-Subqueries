-- Task 9 — Ready to Launch?


SELECT
    C.Title AS Course,
    CM.Title AS Module,
    L.Title AS Lesson,
    ISNULL(L.EstimatedMinutes, 0) AS Minutes,
    CASE
        WHEN CM.Id IS NULL THEN 'Module Missing'
        WHEN L.Id IS NULL THEN 'Lesson Missing'
        WHEN L.IsPublished = 0 THEN 'Draft'
        ELSE 'Ready'
    END AS Status
FROM [academic].[Courses] AS C
LEFT JOIN [content].[CourseModules] AS CM
    ON C.Id = CM.CourseId
LEFT JOIN [content].[Lessons] AS L
    ON CM.Id = L.ModuleId


ORDER BY
    C.Title ASC,
    CM.SortOrder ASC,
    L.SortOrder ASC



