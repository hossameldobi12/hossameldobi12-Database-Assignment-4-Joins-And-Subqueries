-- Task 19 — Fair Department Ranking

SELECT
    D.Name AS Department,
    CA.CoursesNumber AS [Graded Courses],
    CA.DepartmentAverage AS [Department Average]
FROM
(
    SELECT
        DepartmentId,
        AVG(CourseAverage) AS DepartmentAverage,
        COUNT(*) AS CoursesNumber
    FROM
    (
        SELECT
            C.DepartmentId,
            C.Id AS CourseId,
            AVG(E.FinalScore) AS CourseAverage
        FROM [academic].[Courses] AS C
        INNER JOIN [delivery].[Sections] AS S
            ON C.Id = S.CourseId
        INNER JOIN [delivery].[Enrollments] AS E
            ON S.Id = E.SectionId
        GROUP BY
            C.DepartmentId,
            C.Id
    ) AS CourseAverages
    GROUP BY DepartmentId
) AS CA
INNER JOIN [academic].[Departments] AS D
    ON CA.DepartmentId = D.Id
ORDER BY
    CA.DepartmentAverage DESC;