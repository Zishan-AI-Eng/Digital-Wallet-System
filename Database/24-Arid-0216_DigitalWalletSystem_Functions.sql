-- =====================================================================
--  Project  : Digital Wallet System (EasyPaisa-like Mobile Wallet)
--  File     : User-Defined Functions (Task 2 - Minimum 10 Functions)
--  Students : Zeeshan Khan (24-Arid-0216), Qamar ud Din (24-Arid-0169)
--  Section  : AI-6A        Semester : 6th
--  Software : Microsoft SQL Server (SSMS)
--
--  SUMMARY OF FUNCTIONS (Total = 10):
--    A. Scalar-Valued Functions (4):
--       1. fn_GetUserBalance
--       2. fn_CalculateAgentCommission
--       3. fn_GetWalletTier
--       4. fn_GetTotalWalletOutflow
--    B. Inline Table-Valued Functions (3):
--       5. fn_GetWalletsByMinBalance
--       6. fn_GetWalletTransactions
--       7. fn_GetBillPaymentsByType
--    C. Multi-Statement Table-Valued Functions (3):
--       8. fn_GetUserFinancialSummary
--       9. fn_GetAgentPerformanceReport
--      10. fn_GetBillerRevenueStats
-- =====================================================================

USE DigitalWalletDB;
GO


-- =====================================================================
--  PART A : SCALAR-VALUED FUNCTIONS (4 Functions)
-- =====================================================================

-- 1. Returns the wallet balance of a user (returns 0.00 if invalid user or no wallet)
CREATE OR ALTER FUNCTION dbo.fn_GetUserBalance (@UserID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Balance DECIMAL(12,2);

    IF @UserID IS NULL OR @UserID <= 0
        RETURN 0.00;

    SELECT @Balance = Balance
    FROM Wallet
    WHERE UserID = @UserID;

    RETURN ISNULL(@Balance, 0.00);
END
GO

-- 2. Calculates commission (in Rs) earned by an Active agent on a transaction amount
CREATE OR ALTER FUNCTION dbo.fn_CalculateAgentCommission (
    @AgentID INT,
    @Amount  DECIMAL(12,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Rate DECIMAL(5,2);
    DECLARE @Status VARCHAR(10);

    IF @AgentID IS NULL OR @AgentID <= 0 OR @Amount IS NULL OR @Amount <= 0
        RETURN 0.00;

    SELECT @Rate = CommissionRate, @Status = Status
    FROM Agent
    WHERE AgentID = @AgentID;

    IF @Rate IS NULL OR @Status <> 'Active'
        RETURN 0.00;

    RETURN ROUND((@Amount * @Rate) / 100.0, 2);
END
GO

-- 3. Classifies a wallet into Platinum / Gold / Standard / Suspended tier
CREATE OR ALTER FUNCTION dbo.fn_GetWalletTier (@WalletID INT)
RETURNS VARCHAR(30)
AS
BEGIN
    DECLARE @Balance DECIMAL(12,2);
    DECLARE @Status VARCHAR(10);

    IF @WalletID IS NULL OR @WalletID <= 0
        RETURN 'Invalid Wallet ID';

    SELECT @Balance = Balance, @Status = Status
    FROM Wallet
    WHERE WalletID = @WalletID;

    IF @Status IS NULL
        RETURN 'Wallet Not Found';

    IF @Status = 'Suspended'
        RETURN 'Suspended';

    IF @Balance >= 25000.00
        RETURN 'Platinum';

    IF @Balance >= 10000.00
        RETURN 'Gold';

    RETURN 'Standard';
END
GO

-- 4. Calculates total successful money spent/sent out from a wallet (Transfers + Cash-out + Bills)
CREATE OR ALTER FUNCTION dbo.fn_GetTotalWalletOutflow (@WalletID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @TxOut DECIMAL(12,2);
    DECLARE @BillsOut DECIMAL(12,2);

    IF @WalletID IS NULL OR @WalletID <= 0
        RETURN 0.00;

    SELECT @TxOut = ISNULL(SUM(Amount), 0.00)
    FROM Transactions
    WHERE SenderWalletID = @WalletID AND Status = 'Success';

    SELECT @BillsOut = ISNULL(SUM(Amount), 0.00)
    FROM Bill_Payment
    WHERE WalletID = @WalletID AND Status = 'Success';

    RETURN @TxOut + @BillsOut;
END
GO


-- =====================================================================
--  PART B : INLINE TABLE-VALUED FUNCTIONS (3 Functions)
-- =====================================================================

-- 5. Returns all active wallets having balance >= @MinBalance
CREATE OR ALTER FUNCTION dbo.fn_GetWalletsByMinBalance (@MinBalance DECIMAL(12,2))
RETURNS TABLE
AS
RETURN
(
    SELECT w.WalletID,
           u.UserID,
           u.FullName,
           u.MobileNumber,
           w.Balance,
           w.CreatedDate,
           w.Status
    FROM Wallet w
    JOIN Users u ON w.UserID = u.UserID
    WHERE w.Status = 'Active'
      AND w.Balance >= CASE WHEN ISNULL(@MinBalance, 0) < 0 THEN 0 ELSE ISNULL(@MinBalance, 0) END
);
GO

-- 6. Returns all transactions (incoming or outgoing) for a specific WalletID
CREATE OR ALTER FUNCTION dbo.fn_GetWalletTransactions (@WalletID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT t.TransactionID,
           t.TransactionType,
           CASE
               WHEN t.SenderWalletID = @WalletID THEN 'Debit (-)'
               ELSE 'Credit (+)'
           END AS Direction,
           t.Amount,
           t.TransactionDate,
           t.Status,
           ISNULL(t.Description, '') AS Description
    FROM Transactions t
    WHERE @WalletID > 0
      AND (t.SenderWalletID = @WalletID OR t.ReceiverWalletID = @WalletID)
);
GO

-- 7. Returns all bill payments filtered by PaymentType ('Utility Bill' or 'Mobile Top-up')
CREATE OR ALTER FUNCTION dbo.fn_GetBillPaymentsByType (@PaymentType VARCHAR(20))
RETURNS TABLE
AS
RETURN
(
    SELECT bp.BillPaymentID,
           u.FullName AS UserName,
           bl.BillerName,
           bl.Category,
           bp.ConsumerNumber,
           bp.PaymentType,
           bp.Amount,
           bp.PaymentDate,
           bp.Status
    FROM Bill_Payment bp
    JOIN Wallet w  ON bp.WalletID = w.WalletID
    JOIN Users u   ON w.UserID = u.UserID
    JOIN Biller bl ON bp.BillerID = bl.BillerID
    WHERE bp.PaymentType = LTRIM(RTRIM(@PaymentType))
);
GO


-- =====================================================================
--  PART C : MULTI-STATEMENT TABLE-VALUED FUNCTIONS (3 Functions)
-- =====================================================================

-- 8. Returns a complete financial summary for a user (Balance, Tier, Total Inflow, Total Outflow)
CREATE OR ALTER FUNCTION dbo.fn_GetUserFinancialSummary (@UserID INT)
RETURNS @Summary TABLE (
    UserID       INT,
    FullName     VARCHAR(100),
    WalletID     INT,
    CurrentBal   DECIMAL(12,2),
    WalletTier   VARCHAR(30),
    TotalInflow  DECIMAL(12,2),
    TotalOutflow DECIMAL(12,2),
    Remarks      VARCHAR(100)
)
AS
BEGIN
    IF @UserID IS NULL OR @UserID <= 0 OR NOT EXISTS (SELECT 1 FROM Users WHERE UserID = @UserID)
    BEGIN
        INSERT INTO @Summary
        VALUES (ISNULL(@UserID, 0), 'N/A', NULL, 0.00, 'N/A', 0.00, 0.00, 'Error: User ID does not exist.');
        RETURN;
    END

    DECLARE @WalletID INT;
    SELECT @WalletID = WalletID FROM Wallet WHERE UserID = @UserID;

    DECLARE @Inflow DECIMAL(12,2) = 0.00;
    IF @WalletID IS NOT NULL
    BEGIN
        SELECT @Inflow = ISNULL(SUM(Amount), 0.00)
        FROM Transactions
        WHERE ReceiverWalletID = @WalletID AND Status = 'Success';
    END

    INSERT INTO @Summary
    SELECT u.UserID,
           u.FullName,
           w.WalletID,
           ISNULL(w.Balance, 0.00),
           CASE WHEN w.WalletID IS NULL THEN 'No Wallet' ELSE dbo.fn_GetWalletTier(w.WalletID) END,
           @Inflow,
           CASE WHEN w.WalletID IS NULL THEN 0.00 ELSE dbo.fn_GetTotalWalletOutflow(w.WalletID) END,
           CASE
               WHEN u.Status = 'Blocked' THEN 'User account is blocked'
               WHEN w.WalletID IS NULL THEN 'User has no wallet yet'
               WHEN w.Status = 'Suspended' THEN 'Wallet is suspended'
               ELSE 'Account is active and verified'
           END
    FROM Users u
    LEFT JOIN Wallet w ON u.UserID = w.UserID
    WHERE u.UserID = @UserID;

    RETURN;
END
GO

-- 9. Generates agent cash-in/cash-out volume and actual commission earned report
CREATE OR ALTER FUNCTION dbo.fn_GetAgentPerformanceReport ()
RETURNS @Report TABLE (
    AgentID           INT,
    AgentName         VARCHAR(100),
    ShopLocation      VARCHAR(150),
    Status            VARCHAR(10),
    TotalTransactions INT,
    TotalVolume       DECIMAL(12,2),
    CommissionEarned  DECIMAL(12,2)
)
AS
BEGIN
    INSERT INTO @Report
    SELECT a.AgentID,
           a.AgentName,
           a.ShopLocation,
           a.Status,
           COUNT(t.TransactionID),
           ISNULL(SUM(t.Amount), 0.00),
           ROUND(ISNULL(SUM(t.Amount), 0.00) * (a.CommissionRate / 100.0), 2)
    FROM Agent a
    LEFT JOIN Transactions t ON a.AgentID = t.AgentID AND t.Status = 'Success'
    GROUP BY a.AgentID, a.AgentName, a.ShopLocation, a.Status, a.CommissionRate
    ORDER BY ISNULL(SUM(t.Amount), 0.00) DESC, a.AgentID ASC;

    RETURN;
END
GO

-- 10. Aggregates bill payment counts, collected revenue, and share % per Biller Category
CREATE OR ALTER FUNCTION dbo.fn_GetBillerRevenueStats ()
RETURNS @Stats TABLE (
    Category        VARCHAR(30),
    BillerType      VARCHAR(10),
    PaymentsCount   INT,
    TotalRevenue    DECIMAL(12,2),
    RevenueSharePct DECIMAL(5,2)
)
AS
BEGIN
    DECLARE @GrandRevenue DECIMAL(12,2);
    SELECT @GrandRevenue = ISNULL(SUM(Amount), 0.00)
    FROM Bill_Payment
    WHERE Status = 'Success';

    INSERT INTO @Stats
    SELECT bl.Category,
           bl.BillerType,
           COUNT(bp.BillPaymentID),
           ISNULL(SUM(bp.Amount), 0.00),
           CASE
               WHEN @GrandRevenue <= 0 THEN 0.00
               ELSE ROUND((ISNULL(SUM(bp.Amount), 0.00) * 100.0) / @GrandRevenue, 2)
           END
    FROM Biller bl
    LEFT JOIN Bill_Payment bp ON bl.BillerID = bp.BillerID AND bp.Status = 'Success'
    GROUP BY bl.Category, bl.BillerType
    ORDER BY ISNULL(SUM(bp.Amount), 0.00) DESC;

    RETURN;
END
GO


-- =====================================================================
--  TESTING / EXECUTION QUERIES (Valid + Invalid Inputs)
-- =====================================================================

-- A. Scalar Function Tests (Valid + Invalid)
SELECT dbo.fn_GetUserBalance(1) AS AdminBalance,
       dbo.fn_GetUserBalance(-1) AS InvalidUserBalance;

SELECT dbo.fn_CalculateAgentCommission(1, 10000.00) AS ActiveAgentCommission,
       dbo.fn_CalculateAgentCommission(10, 10000.00) AS InactiveAgentCommission;

SELECT dbo.fn_GetWalletTier(1) AS Wallet1_Tier,
       dbo.fn_GetWalletTier(19) AS SuspendedWalletTier,
       dbo.fn_GetWalletTier(999) AS NonExistentWalletTier;

SELECT dbo.fn_GetTotalWalletOutflow(1) AS Wallet1_TotalOutflow,
       dbo.fn_GetTotalWalletOutflow(-5) AS InvalidWalletOutflow;

-- B. Inline Table-Valued Function Tests
SELECT * FROM dbo.fn_GetWalletsByMinBalance(20000.00);
SELECT * FROM dbo.fn_GetWalletTransactions(1);
SELECT * FROM dbo.fn_GetBillPaymentsByType('Mobile Top-up');

-- C. Multi-Statement Table-Valued Function Tests (Valid + Invalid)
SELECT * FROM dbo.fn_GetUserFinancialSummary(1);
SELECT * FROM dbo.fn_GetUserFinancialSummary(999);
SELECT * FROM dbo.fn_GetAgentPerformanceReport();
SELECT * FROM dbo.fn_GetBillerRevenueStats();
