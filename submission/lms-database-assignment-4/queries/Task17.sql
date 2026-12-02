--Task 17 — The Runner-Up Price


  

  SELECT
    C.Code,
    C.Title AS Course,
    C.CreditHours,
    C.Price
FROM [academic].[Courses] AS C
WHERE
    C.IsActive = 1
    AND C.Price = (
         SELECT MAX(CC.Price)
         FROM [academic].[Courses] AS CC
         WHERE CC.IsActive = 1 AND CC.Price < 
	    (SELECT  MAX(CCC.Price) FROM [academic].Courses AS CCC  WHERE CCC.IsActive = 1 ))
	 