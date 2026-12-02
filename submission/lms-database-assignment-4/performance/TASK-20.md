# Task 20 --- Developer A vs. Developer B

## 1. Same result?

Rows returned by A: **419,597**\
Rows returned by B: **419,597**

How I proved they are identical: I used `EXCEPT` in both directions.
Both queries returned 0 rows, so the results are identical.

## 2. Actual execution plans

![Developer A plan](screenshots/A_ActualExecutionPlan.png)

![Developer B plan](screenshots/B_ActualExecutionPlan.png)

Both queries produced almost identical execution plans.

## 3. Operators

  -----------------------------------------------------------------------
  Operator                What it does            Why SQL Server chose it
  ----------------------- ----------------------- -----------------------
  Index Scan              Reads rows from an      To read the required
                          index.                  student and enrollment
                                                  data.

  Index Seek              Finds rows using an     It was an alternative
                          index.                  path in the Adaptive
                                                  Join; it returned 0
                                                  actual rows in this
                                                  execution.

  Adaptive Join           Chooses a join method   To choose between
                          at runtime.             Nested Loops and Hash
                                                  Match.

  Sort                    Sorts rows by the       To satisfy the
                          requested columns.      `ORDER BY`.

  Gather Streams          Combines rows from      To collect the parallel
                          parallel threads.       query results.

  SELECT                  Returns the final       To send the requested
                          result.                 rows to the client.
  -----------------------------------------------------------------------

Logical operation: **Left Semi Join**.\
Physical operation: **Adaptive Join**, which used **Hash Match** at
runtime.

## 4. Duplicate enrollments

-   Developer A uses `INNER JOIN`, which can produce duplicate student
    rows. The optimizer uses a Left Semi Join, so each student is
    returned once.
-   Developer B uses `EXISTS`, which checks whether a matching
    enrollment exists and returns each student once.

Both plans use a Left Semi Join. There is no separate Aggregate operator
in either plan.

## 5. Seek / Scan / Sort / Aggregate

-   **Index Seek:** `Enrollments` --- `IX_StudentStatus` (0 actual
    rows).
-   **Index Scan:** `StudentProfiles` ---
    `UQ_StudentProfiles_StudentNumber`.
-   **Index Scan:** `Enrollments` --- `SectionStudent`.
-   **Table Scan:** None.
-   **Sort:** Yes.
-   **Aggregate:** No separate Aggregate operator.

## 6. STATISTICS IO and TIME

![Developer A statistics](screenshots/A_Time.png)

![Developer B statistics](screenshots/B_Time.png)

Initial individual run:

  Metric                Developer A   Developer B
  ------------------- ------------- -------------
  Logical reads              20,262        20,262
  Physical reads                  3             3
  CPU time (ms)                 856         1,141
  Elapsed time (ms)           1,342         1,400

Both queries had the same logical reads.

## 7. Five runs after warm-up

  Run       Order     A elapsed (ms)   B elapsed (ms)
  --------- ------- ---------------- ----------------
  1         A → B              1,402            1,290
  2         B → A              1,890            1,360
  3         A → B              1,322            1,349
  4         B → A              8,594            1,273
  5         A → B              2,017            1,368
  **Avg**                  **3,045**        **1,328**

## 8. Comparison

  -----------------------------------------------------------------------
  Metric                            Developer A               Developer B
  ------------------- ------------------------- -------------------------
  Returned rows                         419,597                   419,597

  Logical reads                          20,262                    20,262

  Physical reads                              3                         3
  (initial run)                                 

  Average CPU time (5                1,312.2 ms                1,267.8 ms
  runs)                                         

  Average elapsed                      3,045 ms                  1,328 ms
  time (5 runs)                                 

  Main logical                   Left Semi Join            Left Semi Join
  operator                                      

  Main physical             Adaptive Join (Hash       Adaptive Join (Hash
  operators           Match), Sort, Index Scan, Match), Sort, Index Scan,
                                 Gather Streams            Gather Streams

  Estimated subtree                     16.1275                   16.1273
  cost                                          

  Final conclusion       Higher average elapsed     Lower average elapsed
                      time; Run 4 was unusually                      time
                                           high 
  -----------------------------------------------------------------------

*Note: Physical reads are from the initial individual runs, not an
average of the five benchmark runs. The average CPU and elapsed times
are calculated from the five benchmark runs.*

## 9. Conclusion

Developer B had the lower average elapsed time in the five runs.
However, Developer A had an unusually high elapsed time in Run 4, which
affected its average.

Both queries returned the same rows and had almost identical execution
plans and logical reads. Their estimated subtree costs were also almost
equal, so the actual measurements are more useful than estimated cost
alone.

The result could change if the data grows or the indexes change, because
SQL Server may choose a different execution plan.
