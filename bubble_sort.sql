-- Create temporary table with unsorted numbers
CREATE TABLE #Numbers (Num INT);
INSERT INTO #Numbers VALUES (5), (3), (8), (4), (2), (7), (1);

-- Declare variables
DECLARE @Outer INT = 1, @Inner INT, @Count INT, @Num1 INT, @Num2 INT;
SELECT @Count = COUNT(*) FROM #Numbers;

-- Outer loop (for each pass)
WHILE @Outer <= @Count
BEGIN
    SET @Inner = 1;

    -- Inner loop (compare and swap adjacent elements)
    WHILE @Inner < @Count
    BEGIN
        -- Retrieve two consecutive numbers
        SELECT @Num1 = Num FROM #Numbers WHERE (SELECT COUNT(*) FROM #Numbers n2 WHERE n2.Num <= #Numbers.Num) = @Inner;
        SELECT @Num2 = Num FROM #Numbers WHERE (SELECT COUNT(*) FROM #Numbers n2 WHERE n2.Num <= #Numbers.Num) = @Inner + 1;

        -- If out of order, swap them
        IF @Num1 > @Num2
        BEGIN
            UPDATE #Numbers SET Num = @Num1 WHERE (SELECT COUNT(*) FROM #Numbers n2 WHERE n2.Num <= #Numbers.Num) = @Inner + 1;
            UPDATE #Numbers SET Num = @Num2 WHERE (SELECT COUNT(*) FROM #Numbers n2 WHERE n2.Num <= #Numbers.Num) = @Inner;
        END
        SET @Inner = @Inner + 1;
    END
    SET @Outer = @Outer + 1;
END

-- Display sorted numbers
SELECT Num FROM #Numbers ORDER BY Num;

DROP TABLE #Numbers;
