--Task 3 — The Student Directory

SELECT 
    S.StudentNumber,
    U.FirstName + ' ' + U.LastName AS [Full Name],
    U.Email,
    CASE
        WHEN U.PhoneNumber IS NULL THEN 'Not Provided'
        ELSE U.PhoneNumber
    END AS Phone,
    S.AdmissionDate AS Admitted,
    DATEDIFF(DAY, S.AdmissionDate, GETUTCDATE()) AS [Days Since Admission],
    S.CurrentGpa
FROM [identity].StudentProfiles AS S
INNER JOIN [identity].Users AS U
    ON S.UserId = U.Id
ORDER BY
    S.AdmissionDate DESC,
    S.StudentNumber ASC;