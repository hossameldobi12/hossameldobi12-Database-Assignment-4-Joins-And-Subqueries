-- Task 5 — The Collections Board
SELECT 
    S.StudentNumber,
    I.InvoiceNumber,
    I.TotalAmount AS Total,
    I.PaidAmount AS Paid,
    I.TotalAmount - I.PaidAmount AS Remaining,
    I.DueAtUtc AS [Due (UTC)],
    DATEDIFF(DAY, SYSUTCDATETIME(), I.DueAtUtc) AS [Days Until Due]
FROM [finance].Invoices AS I
INNER JOIN [identity].StudentProfiles AS S
    ON I.StudentId = S.Id
WHERE I.PaidAmount < I.TotalAmount
ORDER BY Remaining DESC, I.InvoiceNumber ASC;

