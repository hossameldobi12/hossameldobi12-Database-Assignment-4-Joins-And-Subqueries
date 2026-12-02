--Task 2 — Every Department, Even the Empty Ones

Select 
    D.Code AS [Dept Code],
    D.Name As Department, 
	C.Code AS [Course Code],
	CASE 
	WHEN C.Title IS NULL THEN 'No Courses Available'
	ELSE C.Title END AS COURSE
FROM [academic].Departments AS D
LEFT JOIN [academic].Courses AS C
ON C.DepartmentId = D.Id
ORDER BY D.Name ASC , C.Title ASC