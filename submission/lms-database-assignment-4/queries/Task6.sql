-- Task 6 — Big Payments Only

SELECT
    I.InvoiceNumber AS Invoice,
    I.TotalAmount AS [Invoice Total],
    P.Amount AS Payment,
    P.PaidAtUtc AS [Paid At (UTC)],
    CASE
        WHEN P.Id IS NULL THEN 'No Qualifying Payment'
        ELSE 'Payment Recorded'
    END AS Status
FROM [finance].[Invoices] AS I
LEFT JOIN [finance].[Payments] AS P
    ON I.Id = P.InvoiceId
    AND P.Amount >= 500;