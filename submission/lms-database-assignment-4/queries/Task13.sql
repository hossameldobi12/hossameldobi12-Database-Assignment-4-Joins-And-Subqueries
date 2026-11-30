--Task 13 — The Honor Roll of Courses


SELECT
    C.Code,
    C.Title AS Course,
    COUNT(E.FinalScore) AS Graded,
    MAX(E.FinalScore) AS Highest,
    MIN(E.FinalScore) AS Lowest,
    AVG(E.FinalScore) AS Average,
    SUM(
        CASE
            WHEN E.FinalScore >= C.PassingScore THEN 1
            ELSE 0
        END
    ) AS Passed,
    SUM(
        CASE
            WHEN E.FinalScore < C.PassingScore THEN 1
            ELSE 0
        END
    ) AS Failed
FROM [academic].[Courses] AS C
INNER JOIN [delivery].[Sections] AS S
    ON S.CourseId = C.Id
INNER JOIN [delivery].[Enrollments] AS E
    ON E.SectionId = S.Id
WHERE
    C.IsActive = 1
    AND E.FinalScore IS NOT NULL
GROUP BY
    C.Code,
    C.Title,
    C.PassingScore
HAVING
    COUNT(E.FinalScore) >= 10
    AND AVG(E.FinalScore) >= 85
ORDER BY
    AVG(E.FinalScore) DESC;