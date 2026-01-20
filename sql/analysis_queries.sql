-- Select total sales, total tips and overall tip percentage
SELECT
    SUM(TotalAmount) AS TotalSales,              -- Add all ticket amounts
    SUM(TipAmount)   AS TotalTips,               -- Add all tips
    SUM(TipAmount) / SUM(TotalAmount) * 100 AS TipPercentage  -- Tips / Sales * 100
FROM Sales;                                      -- Use the Sales table

-- Daily sales and tips
SELECT
    CONVERT(date, s.ShiftDate) AS [Date],   -- Convert the shift date to a pure date (no time)
    SUM(sa.TotalAmount) AS DailySales,      -- Sum of all sales for that day
    SUM(sa.TipAmount)   AS DailyTips        -- Sum of all tips for that day
FROM Sales sa                               -- Start from Sales (alias: sa)
JOIN Shifts s ON sa.ShiftID = s.ShiftID     -- Join Shifts to know the date of each sale
GROUP BY CONVERT(date, s.ShiftDate)         -- Group results by date
ORDER BY [Date];                            -- Show days in chronological order

-- Performance by staff member (waiter / bartender)
SELECT
    st.Name,                                     
    SUM(sa.TotalAmount) AS TotalSales,           
    SUM(sa.TipAmount)   AS TotalTips,             
    ROUND(                                         
        SUM(sa.TipAmount) / SUM(sa.TotalAmount) * 100, 
        2                                        -- Round to 2 decimal places
    ) AS TipPercentage                           -- Tip percentage for that staff member
FROM Sales sa                                    
JOIN Shifts sh ON sa.ShiftID = sh.ShiftID        -- Link each sale to a shift
JOIN Staff st ON sh.StaffID = st.StaffID         -- Link each shift to a staff member
GROUP BY st.Name                                 -- One row per staff member
ORDER BY TipPercentage DESC;                     -- Best tip percentage at the top

-- Sales by payment method (Card vs Cash, etc.)
SELECT
    PaymentMethod,                      -- Card, Cash, etc.
    SUM(TotalAmount) AS TotalSales,     -- Total money for this method
    COUNT(*)         AS NumberOfTickets -- How many tickets used this method
FROM Sales
GROUP BY PaymentMethod;                 -- One row per payment method
