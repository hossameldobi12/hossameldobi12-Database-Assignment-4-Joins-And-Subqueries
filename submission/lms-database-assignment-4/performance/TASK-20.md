# Task 20 — Developer A vs. Developer B

## 1. Same Result?

- **Rows returned by A:** 419,597
- **Rows returned by B:** 419,597

**How I proved they are identical:**

I used `EXCEPT` in both directions. Both queries returned 0 rows, so the results are identical.

---

## 2. Actual Execution Plans

**Developer A**

![Developer A plan](screenshots/A_ActualExecutionPlan.png)

**Developer B**

![Developer B plan](screenshots/B_ActualExecutionPlan.png)

Both queries produced almost identical execution plans.

---

## 3. Operators

| Operator | What it does | Why SQL Server chose it |
|---|---|---|
| Index Scan | Reads rows from an index. | To read the required student and enrollment data. |
| Index Seek | Finds matching rows using an index. | It was an alternative join path in the Adaptive Join. It returned 0 actual rows in this execution. |
| Adaptive Join | Chooses a join method at runtime. | To choose between Nested Loops and Hash Match. |
| Sort | Sorts the result by StudentNumber and Id. | To satisfy the `ORDER BY`. |
| Gather Streams | Combines rows from parallel threads. | To collect parallel query results. |
| SELECT | Returns the final result. | To send the requested rows to the client. |

- **Logical Operation:** Left Semi Join.
- **Physical Operation:** Adaptive Join, which used Hash Match at runtime.

---

## 4. Duplicate Enrollments

- **Developer A:** Uses `INNER JOIN`, which can produce duplicate students. The optimizer uses a Left Semi Join, so each student is returned once.
- **Developer B:** Uses `EXISTS`, which checks whether a matching enrollment exists and returns each student once.

Both plans use a Left Semi Join, so no separate DISTINCT or Aggregate operator is needed.

---

## 5. Seek / Scan / Sort / Aggregate

- **Index Seek:** `Enrollments` — `IX_StudentStatus` (0 actual rows).
- **Index Scan:** `StudentProfiles` — `UQ_StudentProfiles_StudentNumber`.
- **Index Scan:** `Enrollments` — `SectionStudent`.
- **Table Scan:** None.
- **Sort:** Yes.
- **Aggregate:** No separate Aggregate operator.

---

## 6. STATISTICS IO and TIME

**Developer A**

![Developer A statistics](screenshots/A_Time.png)

**Developer B**

![Developer B statistics](screenshots/B_Time.png)

### Initial Individual Run

| Metric | Developer A | Developer B |
|---|---:|---:|
| Logical Reads | 20,262 | 20,262 |
| Physical Reads | 3 | 3 |
| CPU Time (ms) | 856 | 1,141 |
| Elapsed Time (ms) | 1,342 | 1,400 |

Both queries had the same logical reads.

---

## 7. Five Runs After Warm-up

| Run | Order | A Elapsed (ms) | B Elapsed (ms) |
|---|---|---:|---:|
| 1 | A → B | 1,402 | 1,290 |
| 2 | B → A | 1,890 | 1,360 |
| 3 | A → B | 1,322 | 1,349 |
| 4 | B → A | 8,594 | 1,273 |
| 5 | A → B | 2,017 | 1,368 |
| **Average** | | **3,045** | **1,328** |

---

## 8. Comparison

| Metric | Developer A | Developer B |
|---|---:|---:|
| Returned Rows | 419,597 | 419,597 |
| Logical Reads | 20,262 | 20,262 |
| Physical Reads | 3 | 3 |
| Average CPU Time (ms) | 1,312.2 | 1,267.8 |
| Average Elapsed Time (ms) | 3,045 | 1,328 |
| Main Logical Operator | Left Semi Join | Left Semi Join |
| Main Physical Operators | Adaptive Join (Hash Match), Sort, Index Scan, Gather Streams | Adaptive Join (Hash Match), Sort, Index Scan, Gather Streams |
| Estimated Subtree Cost | 16.1275 | 16.1273 |
| Final Result | Higher average elapsed time, affected by Run 4 | Lower average elapsed time |

*Note: Physical reads are from the initial individual runs. Average CPU and elapsed times are calculated from the five benchmark runs.*

---

## 9. Conclusion

Developer B had the lower average elapsed time in the five runs. However, Developer A had an unusually high elapsed time in Run 4, which affected its average.

Both queries returned the same rows and had almost identical execution plans and logical reads. Their estimated subtree costs were also almost equal.

The result could change if the data grows or the indexes change, because SQL Server may choose a different execution plan.