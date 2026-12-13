-- =====================================================================
--  Project  : Digital Wallet System (EasyPaisa-like Mobile Wallet)
--  File     : Stored Procedures (Task 2 & Task 3 GUI Backend)
--  Students : Zeeshan Khan (24-Arid-0216), Qamar ud Din (24-Arid-0169)
--  Section  : AI-6A        Semester : 6th
--  Software : Microsoft SQL Server (SSMS)
-- =====================================================================

USE DigitalWalletDB;
GO


-- =====================================================================
--  MODULE 1 : LOGIN & SESSION ACTIVITY
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_LoginUser
    @MobileNumber VARCHAR(11),
    @PIN          VARCHAR(20),
    @IPAddress    VARCHAR(45) = '127.0.0.1'
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @UserID INT;
    DECLARE @RealPIN VARCHAR(20);
    DECLARE @Status VARCHAR(10);
    DECLARE @Role VARCHAR(10);
    DECLARE @LogID INT;

    IF ISNULL(LTRIM(RTRIM(@MobileNumber)), '') = '' OR ISNULL(LTRIM(RTRIM(@PIN)), '') = ''
    BEGIN
        RAISERROR('Please enter mobile number and PIN.', 16, 1);
        RETURN;
    END

    SELECT @UserID = UserID, @RealPIN = PIN_Password, @Status = Status, @Role = Role
    FROM Users
    WHERE MobileNumber = @MobileNumber;

    IF @UserID IS NULL
    BEGIN
        RAISERROR('This mobile number is not registered.', 16, 1);
        RETURN;
    END

    SELECT @LogID = ISNULL(MAX(LogID), 0) + 1 FROM User_Activity_Log;

    IF @RealPIN <> @PIN
    BEGIN
        INSERT INTO User_Activity_Log VALUES (@LogID, @UserID, 'Failed Login', GETDATE(), @IPAddress);
        RAISERROR('Wrong PIN. Please try again.', 16, 1);
        RETURN;
    END

    IF @Status = 'Blocked'
    BEGIN
        RAISERROR('Your account is blocked. Please contact the admin.', 16, 1);
        RETURN;
    END

    IF @Role <> 'Admin'
    BEGIN
        RAISERROR('Only an Admin can open this management portal.', 16, 1);
        RETURN;
    END

    INSERT INTO User_Activity_Log VALUES (@LogID, @UserID, 'Login', GETDATE(), @IPAddress);

    SELECT UserID, FullName, Role FROM Users WHERE UserID = @UserID;
END
GO

CREATE OR ALTER PROCEDURE usp_InsertLog
    @UserID       INT,
    @ActivityType VARCHAR(30),
    @IPAddress    VARCHAR(45) = '127.0.0.1'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @NewID INT;

    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserID = @UserID)
        RETURN;

    IF @ActivityType NOT IN ('Login', 'Logout', 'Registration', 'Profile Update', 'PIN Change', 'Failed Login')
        RETURN;

    SELECT @NewID = ISNULL(MAX(LogID), 0) + 1 FROM User_Activity_Log;
    INSERT INTO User_Activity_Log VALUES (@NewID, @UserID, @ActivityType, GETDATE(), @IPAddress);
END
GO


-- =====================================================================
--  MODULE 2 : USER MANAGEMENT (Register, View, Search, Edit, Delete)
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_InsertUser
    @FullName     VARCHAR(100),
    @MobileNumber VARCHAR(11),
    @Email        VARCHAR(100),
    @CNIC         VARCHAR(15),
    @PIN          VARCHAR(20),
    @Role         VARCHAR(10) = 'Customer',
    @Status       VARCHAR(10) = 'Active'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @NewID INT;

    IF ISNULL(LTRIM(RTRIM(@FullName)), '') = '' OR ISNULL(LTRIM(RTRIM(@MobileNumber)), '') = ''
       OR ISNULL(LTRIM(RTRIM(@Email)), '') = '' OR ISNULL(LTRIM(RTRIM(@CNIC)), '') = ''
       OR ISNULL(LTRIM(RTRIM(@PIN)), '') = ''
    BEGIN
        RAISERROR('Please fill all the fields.', 16, 1);
        RETURN;
    END

    IF LEN(@MobileNumber) <> 11 OR LEFT(@MobileNumber, 2) <> '03' OR @MobileNumber LIKE '%[^0-9]%'
    BEGIN
        RAISERROR('Mobile number must be 11 digits and start with 03.', 16, 1);
        RETURN;
    END

    IF @Email NOT LIKE '%_@_%._%'
    BEGIN
        RAISERROR('Email address is not valid.', 16, 1);
        RETURN;
    END

    IF LEN(@CNIC) <> 15 OR SUBSTRING(@CNIC, 6, 1) <> '-' OR SUBSTRING(@CNIC, 14, 1) <> '-'
       OR REPLACE(@CNIC, '-', '') LIKE '%[^0-9]%'
    BEGIN
        RAISERROR('CNIC must be in this format: 12345-1234567-1', 16, 1);
        RETURN;
    END

    IF LEN(@PIN) <> 4 OR @PIN LIKE '%[^0-9]%'
    BEGIN
        RAISERROR('PIN must be exactly 4 digits.', 16, 1);
        RETURN;
    END

    IF @Role NOT IN ('Admin', 'Customer')
    BEGIN
        RAISERROR('Role must be Admin or Customer.', 16, 1);
        RETURN;
    END

    IF @Status NOT IN ('Active', 'Blocked')
    BEGIN
        RAISERROR('Status must be Active or Blocked.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Users WHERE MobileNumber = @MobileNumber)
    BEGIN
        RAISERROR('This mobile number is already registered.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM Users WHERE Email = @Email)
    BEGIN
        RAISERROR('This email is already registered.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM Users WHERE CNIC = @CNIC)
    BEGIN
        RAISERROR('This CNIC is already registered.', 16, 1);
        RETURN;
    END

    SELECT @NewID = ISNULL(MAX(UserID), 0) + 1 FROM Users;

    -- Note: trg_AuditUserChanges automatically records 'Registration' in User_Activity_Log
    INSERT INTO Users
    VALUES (@NewID, @FullName, @MobileNumber, @Email, @CNIC, @PIN, @Role, CAST(GETDATE() AS DATE), @Status);
END
GO

CREATE OR ALTER PROCEDURE usp_ViewUsers
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UserID, FullName, MobileNumber, Email, CNIC, Role, RegistrationDate, Status
    FROM Users
    ORDER BY UserID;
END
GO

CREATE OR ALTER PROCEDURE usp_SearchUsers
    @SearchText VARCHAR(100) = ''
AS
BEGIN
    SET NOCOUNT ON;
    SELECT UserID, FullName, MobileNumber, Email, CNIC, Role, RegistrationDate, Status
    FROM Users
    WHERE CAST(UserID AS VARCHAR(10)) = @SearchText
       OR FullName LIKE '%' + @SearchText + '%'
       OR MobileNumber LIKE '%' + @SearchText + '%'
       OR Email LIKE '%' + @SearchText + '%'
       OR CNIC LIKE '%' + @SearchText + '%'
    ORDER BY UserID;
END
GO

CREATE OR ALTER PROCEDURE usp_UpdateUser
    @UserID       INT,
    @FullName     VARCHAR(100),
    @MobileNumber VARCHAR(11),
    @Email        VARCHAR(100),
    @CNIC         VARCHAR(15),
    @PIN          VARCHAR(20) = NULL,
    @Role         VARCHAR(10),
    @Status       VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserID = @UserID)
    BEGIN
        RAISERROR('User not found.', 16, 1);
        RETURN;
    END

    IF ISNULL(LTRIM(RTRIM(@FullName)), '') = '' OR ISNULL(LTRIM(RTRIM(@MobileNumber)), '') = ''
       OR ISNULL(LTRIM(RTRIM(@Email)), '') = '' OR ISNULL(LTRIM(RTRIM(@CNIC)), '') = ''
    BEGIN
        RAISERROR('Please fill all the fields.', 16, 1);
        RETURN;
    END

    IF LEN(@MobileNumber) <> 11 OR LEFT(@MobileNumber, 2) <> '03' OR @MobileNumber LIKE '%[^0-9]%'
    BEGIN
        RAISERROR('Mobile number must be 11 digits and start with 03.', 16, 1);
        RETURN;
    END

    IF @Email NOT LIKE '%_@_%._%'
    BEGIN
        RAISERROR('Email address is not valid.', 16, 1);
        RETURN;
    END

    IF LEN(@CNIC) <> 15 OR SUBSTRING(@CNIC, 6, 1) <> '-' OR SUBSTRING(@CNIC, 14, 1) <> '-'
       OR REPLACE(@CNIC, '-', '') LIKE '%[^0-9]%'
    BEGIN
        RAISERROR('CNIC must be in this format: 12345-1234567-1', 16, 1);
        RETURN;
    END

    IF ISNULL(@PIN, '') <> '' AND (LEN(@PIN) <> 4 OR @PIN LIKE '%[^0-9]%')
    BEGIN
        RAISERROR('PIN must be exactly 4 digits.', 16, 1);
        RETURN;
    END

    IF @Role NOT IN ('Admin', 'Customer')
    BEGIN
        RAISERROR('Role must be Admin or Customer.', 16, 1);
        RETURN;
    END
    IF @Status NOT IN ('Active', 'Blocked')
    BEGIN
        RAISERROR('Status must be Active or Blocked.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Users WHERE MobileNumber = @MobileNumber AND UserID <> @UserID)
    BEGIN
        RAISERROR('This mobile number belongs to another user.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM Users WHERE Email = @Email AND UserID <> @UserID)
    BEGIN
        RAISERROR('This email belongs to another user.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM Users WHERE CNIC = @CNIC AND UserID <> @UserID)
    BEGIN
        RAISERROR('This CNIC belongs to another user.', 16, 1);
        RETURN;
    END

    -- Note: trg_AuditUserChanges automatically records 'Profile Update' or 'PIN Change'
    UPDATE Users
    SET FullName     = @FullName,
        MobileNumber = @MobileNumber,
        Email        = @Email,
        CNIC         = @CNIC,
        PIN_Password = CASE WHEN ISNULL(@PIN, '') = '' THEN PIN_Password ELSE @PIN END,
        Role         = @Role,
        Status       = @Status
    WHERE UserID = @UserID;
END
GO

CREATE OR ALTER PROCEDURE usp_DeleteUser
    @UserID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserID = @UserID)
    BEGIN
        RAISERROR('User not found.', 16, 1);
        RETURN;
    END

    IF @UserID = 1
    BEGIN
        RAISERROR('Cannot delete the primary system Admin account.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Wallet WHERE UserID = @UserID)
    BEGIN
        RAISERROR('Cannot delete: this user has a wallet. Block the user instead.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Bank_Account WHERE UserID = @UserID)
    BEGIN
        RAISERROR('Cannot delete: this user has linked bank accounts. Block the user instead.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        DELETE FROM User_Activity_Log WHERE UserID = @UserID;
        DELETE FROM Users WHERE UserID = @UserID;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @ErrMsg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@ErrMsg, 16, 1);
    END CATCH
END
GO


-- =====================================================================
--  MODULE 3 : WALLET MANAGEMENT (CRUD + Cash-In + Cash-Out)
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_InsertWallet
    @UserID  INT,
    @Balance DECIMAL(12,2) = 0,
    @Status  VARCHAR(10) = 'Active'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @NewID INT;

    IF NOT EXISTS (SELECT 1 FROM Users WHERE UserID = @UserID)
    BEGIN
        RAISERROR('This user does not exist.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Wallet WHERE UserID = @UserID)
    BEGIN
        RAISERROR('This user already has a wallet.', 16, 1);
        RETURN;
    END

    IF @Balance < 0
    BEGIN
        RAISERROR('Balance cannot be negative.', 16, 1);
        RETURN;
    END

    IF @Status NOT IN ('Active', 'Suspended')
    BEGIN
        RAISERROR('Status must be Active or Suspended.', 16, 1);
        RETURN;
    END

    SELECT @NewID = ISNULL(MAX(WalletID), 0) + 1 FROM Wallet;

    INSERT INTO Wallet
    VALUES (@NewID, @UserID, @Balance, CAST(GETDATE() AS DATE), @Status);
END
GO

CREATE OR ALTER PROCEDURE usp_ViewWallets
AS
BEGIN
    SET NOCOUNT ON;
    SELECT w.WalletID, w.UserID, u.FullName, u.MobileNumber, w.Balance, w.CreatedDate, w.Status
    FROM Wallet w
    JOIN Users u ON w.UserID = u.UserID
    ORDER BY w.WalletID;
END
GO

CREATE OR ALTER PROCEDURE usp_SearchWallets
    @SearchText VARCHAR(100) = ''
AS
BEGIN
    SET NOCOUNT ON;
    SELECT w.WalletID, w.UserID, u.FullName, u.MobileNumber, w.Balance, w.CreatedDate, w.Status
    FROM Wallet w
    JOIN Users u ON w.UserID = u.UserID
    WHERE CAST(w.WalletID AS VARCHAR(10)) = @SearchText
       OR u.FullName LIKE '%' + @SearchText + '%'
       OR u.MobileNumber LIKE '%' + @SearchText + '%'
    ORDER BY w.WalletID;
END
GO

CREATE OR ALTER PROCEDURE usp_UpdateWallet
    @WalletID INT,
    @Status   VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Wallet WHERE WalletID = @WalletID)
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END

    IF @Status NOT IN ('Active', 'Suspended')
    BEGIN
        RAISERROR('Status must be Active or Suspended.', 16, 1);
        RETURN;
    END

    UPDATE Wallet SET Status = @Status WHERE WalletID = @WalletID;
END
GO

CREATE OR ALTER PROCEDURE usp_DeleteWallet
    @WalletID INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Wallet WHERE WalletID = @WalletID)
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Transactions WHERE SenderWalletID = @WalletID OR ReceiverWalletID = @WalletID)
    BEGIN
        RAISERROR('Cannot delete: this wallet has transaction history. Suspend it instead.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Bill_Payment WHERE WalletID = @WalletID)
    BEGIN
        RAISERROR('Cannot delete: this wallet has bill payment history. Suspend it instead.', 16, 1);
        RETURN;
    END

    DELETE FROM Wallet WHERE WalletID = @WalletID;
END
GO

CREATE OR ALTER PROCEDURE usp_GetWalletsDropdown
AS
BEGIN
    SET NOCOUNT ON;
    SELECT w.WalletID,
           '#' + CAST(w.WalletID AS VARCHAR(10)) + ' - ' + u.FullName
           + ' (Rs ' + CONVERT(VARCHAR(30), CAST(w.Balance AS MONEY), 1) + ')' AS DisplayName
    FROM Wallet w
    JOIN Users u ON w.UserID = u.UserID
    WHERE w.Status = 'Active'
    ORDER BY w.WalletID;
END
GO

CREATE OR ALTER PROCEDURE usp_GetActiveAgents
AS
BEGIN
    SET NOCOUNT ON;
    SELECT AgentID,
           AgentName + ' - ' + ShopLocation AS DisplayName
    FROM Agent
    WHERE Status = 'Active'
    ORDER BY AgentName;
END
GO

-- Add Money to Wallet (Cash-In)
CREATE OR ALTER PROCEDURE usp_CashIn
    @ReceiverWalletID INT,
    @AgentID          INT,
    @Amount           DECIMAL(12,2),
    @Description      VARCHAR(200) = 'Cash-in deposit via agent'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @WalletStatus VARCHAR(10);
    DECLARE @AgentStatus VARCHAR(10);
    DECLARE @NewID INT;

    IF @Amount IS NULL OR @Amount <= 0
    BEGIN
        RAISERROR('Amount must be greater than 0.', 16, 1);
        RETURN;
    END

    SELECT @WalletStatus = Status FROM Wallet WHERE WalletID = @ReceiverWalletID;
    IF @WalletStatus IS NULL
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END
    IF @WalletStatus <> 'Active'
    BEGIN
        RAISERROR('This wallet is suspended. Activate it before adding money.', 16, 1);
        RETURN;
    END

    SELECT @AgentStatus = Status FROM Agent WHERE AgentID = @AgentID;
    IF @AgentStatus IS NULL OR @AgentStatus <> 'Active'
    BEGIN
        RAISERROR('Please select an active agent.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        SELECT @NewID = ISNULL(MAX(TransactionID), 0) + 1 FROM Transactions;
        UPDATE Wallet SET Balance = Balance + @Amount WHERE WalletID = @ReceiverWalletID;
        INSERT INTO Transactions
        VALUES (@NewID, NULL, @ReceiverWalletID, NULL, @AgentID, 'Cash-in', @Amount, GETDATE(), 'Success', @Description);
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @Err NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@Err, 16, 1);
    END CATCH
END
GO

-- Withdraw Money from Wallet (Cash-Out)
CREATE OR ALTER PROCEDURE usp_CashOut
    @SenderWalletID INT,
    @AgentID        INT,
    @Amount         DECIMAL(12,2),
    @Description    VARCHAR(200) = 'Cash-out withdrawal via agent'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @WalletStatus VARCHAR(10);
    DECLARE @WalletBalance DECIMAL(12,2);
    DECLARE @AgentStatus VARCHAR(10);
    DECLARE @NewID INT;

    IF @Amount IS NULL OR @Amount <= 0
    BEGIN
        RAISERROR('Amount must be greater than 0.', 16, 1);
        RETURN;
    END

    SELECT @WalletStatus = Status, @WalletBalance = Balance
    FROM Wallet WHERE WalletID = @SenderWalletID;

    IF @WalletStatus IS NULL
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END
    IF @WalletStatus <> 'Active'
    BEGIN
        RAISERROR('This wallet is suspended.', 16, 1);
        RETURN;
    END
    IF @WalletBalance < @Amount
    BEGIN
        RAISERROR('Insufficient balance in the wallet.', 16, 1);
        RETURN;
    END

    SELECT @AgentStatus = Status FROM Agent WHERE AgentID = @AgentID;
    IF @AgentStatus IS NULL OR @AgentStatus <> 'Active'
    BEGIN
        RAISERROR('Please select an active agent.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        SELECT @NewID = ISNULL(MAX(TransactionID), 0) + 1 FROM Transactions;
        UPDATE Wallet SET Balance = Balance - @Amount WHERE WalletID = @SenderWalletID;
        INSERT INTO Transactions
        VALUES (@NewID, @SenderWalletID, NULL, NULL, @AgentID, 'Cash-out', @Amount, GETDATE(), 'Success', @Description);
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @Err NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@Err, 16, 1);
    END CATCH
END
GO


-- =====================================================================
--  MODULE 4 : TRANSACTIONS (Send Money, Receive Money, Bank Transfer, View, Search)
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_WalletTransfer
    @SenderWalletID   INT,
    @ReceiverWalletID INT,
    @Amount           DECIMAL(12,2),
    @TransactionType  VARCHAR(20) = 'Send',
    @Description      VARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @SenderStatus VARCHAR(10);
    DECLARE @SenderBalance DECIMAL(12,2);
    DECLARE @ReceiverStatus VARCHAR(10);
    DECLARE @NewID INT;

    IF @TransactionType NOT IN ('Send', 'Receive')
    BEGIN
        RAISERROR('Transaction type must be Send or Receive.', 16, 1);
        RETURN;
    END

    IF @Amount IS NULL OR @Amount <= 0
    BEGIN
        RAISERROR('Amount must be greater than 0.', 16, 1);
        RETURN;
    END

    IF @SenderWalletID = @ReceiverWalletID
    BEGIN
        RAISERROR('Sender and receiver wallet cannot be the same.', 16, 1);
        RETURN;
    END

    SELECT @SenderStatus = Status, @SenderBalance = Balance
    FROM Wallet WHERE WalletID = @SenderWalletID;
    IF @SenderStatus IS NULL
    BEGIN
        RAISERROR('Sender wallet not found.', 16, 1);
        RETURN;
    END
    IF @SenderStatus <> 'Active'
    BEGIN
        RAISERROR('Sender wallet is suspended.', 16, 1);
        RETURN;
    END

    SELECT @ReceiverStatus = Status
    FROM Wallet WHERE WalletID = @ReceiverWalletID;
    IF @ReceiverStatus IS NULL
    BEGIN
        RAISERROR('Receiver wallet not found.', 16, 1);
        RETURN;
    END
    IF @ReceiverStatus <> 'Active'
    BEGIN
        RAISERROR('Receiver wallet is suspended.', 16, 1);
        RETURN;
    END

    IF @SenderBalance < @Amount
    BEGIN
        RAISERROR('Insufficient balance in the sender wallet.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        SELECT @NewID = ISNULL(MAX(TransactionID), 0) + 1 FROM Transactions;
        UPDATE Wallet SET Balance = Balance - @Amount WHERE WalletID = @SenderWalletID;
        UPDATE Wallet SET Balance = Balance + @Amount WHERE WalletID = @ReceiverWalletID;
        INSERT INTO Transactions
        VALUES (@NewID, @SenderWalletID, @ReceiverWalletID, NULL, NULL,
                @TransactionType, @Amount, GETDATE(), 'Success',
                ISNULL(NULLIF(LTRIM(RTRIM(@Description)), ''),
                       CASE WHEN @TransactionType = 'Send' THEN 'Wallet transfer sent' ELSE 'Wallet payment received' END));
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @Err NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@Err, 16, 1);
    END CATCH
END
GO

CREATE OR ALTER PROCEDURE usp_BankTransfer
    @SenderWalletID INT,
    @BankAccountID  INT,
    @Amount         DECIMAL(12,2),
    @Description    VARCHAR(200) = 'Transfer to bank account'
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @WalletStatus VARCHAR(10);
    DECLARE @WalletBalance DECIMAL(12,2);
    DECLARE @NewID INT;

    IF @Amount IS NULL OR @Amount <= 0
    BEGIN
        RAISERROR('Amount must be greater than 0.', 16, 1);
        RETURN;
    END

    SELECT @WalletStatus = Status, @WalletBalance = Balance
    FROM Wallet WHERE WalletID = @SenderWalletID;
    IF @WalletStatus IS NULL
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END
    IF @WalletStatus <> 'Active'
    BEGIN
        RAISERROR('This wallet is suspended.', 16, 1);
        RETURN;
    END
    IF @WalletBalance < @Amount
    BEGIN
        RAISERROR('Insufficient balance in the wallet.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM Bank_Account WHERE BankAccountID = @BankAccountID)
    BEGIN
        RAISERROR('Target bank account not found.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        SELECT @NewID = ISNULL(MAX(TransactionID), 0) + 1 FROM Transactions;
        UPDATE Wallet SET Balance = Balance - @Amount WHERE WalletID = @SenderWalletID;
        INSERT INTO Transactions
        VALUES (@NewID, @SenderWalletID, NULL, @BankAccountID, NULL,
                'Bank Transfer', @Amount, GETDATE(), 'Success',
                ISNULL(NULLIF(LTRIM(RTRIM(@Description)), ''), 'Transfer to bank account'));
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @Err NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@Err, 16, 1);
    END CATCH
END
GO

CREATE OR ALTER PROCEDURE usp_GetBankAccountsDropdown
AS
BEGIN
    SET NOCOUNT ON;
    SELECT BankAccountID,
           BankName + ' - ' + AccountTitle + ' (' + AccountNumber + ')' AS DisplayName
    FROM Bank_Account
    ORDER BY BankName, AccountTitle;
END
GO

CREATE OR ALTER PROCEDURE usp_ViewTransactions
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM vw_TransactionReports ORDER BY TransactionID DESC;
END
GO

CREATE OR ALTER PROCEDURE usp_SearchTransactions
    @SearchText VARCHAR(100) = ''
AS
BEGIN
    SET NOCOUNT ON;
    SELECT *
    FROM vw_TransactionReports
    WHERE CAST(TransactionID AS VARCHAR(10)) = @SearchText
       OR TransactionType LIKE '%' + @SearchText + '%'
       OR Status LIKE '%' + @SearchText + '%'
       OR SenderName LIKE '%' + @SearchText + '%'
       OR ReceiverName LIKE '%' + @SearchText + '%'
       OR AgentName LIKE '%' + @SearchText + '%'
       OR BankAccount LIKE '%' + @SearchText + '%'
       OR Description LIKE '%' + @SearchText + '%'
    ORDER BY TransactionID DESC;
END
GO


-- =====================================================================
--  MODULE 5 : BILL PAYMENT & MOBILE TOP-UP
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_GetBillersDropdown
    @PaymentType VARCHAR(20) = 'Utility Bill'
AS
BEGIN
    SET NOCOUNT ON;
    SELECT BillerID,
           BillerName + ' (' + Category + ')' AS DisplayName
    FROM Biller
    WHERE (@PaymentType = 'Mobile Top-up' AND Category = 'Mobile Network')
       OR (@PaymentType <> 'Mobile Top-up' AND Category <> 'Mobile Network')
    ORDER BY BillerName;
END
GO

CREATE OR ALTER PROCEDURE usp_PayBill
    @WalletID       INT,
    @BillerID       INT,
    @ConsumerNumber VARCHAR(20),
    @PaymentType    VARCHAR(20),
    @Amount         DECIMAL(12,2)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @WalletStatus VARCHAR(10);
    DECLARE @WalletBalance DECIMAL(12,2);
    DECLARE @Category VARCHAR(30);
    DECLARE @NewID INT;

    IF ISNULL(LTRIM(RTRIM(@ConsumerNumber)), '') = ''
    BEGIN
        RAISERROR('Please enter the consumer or mobile number.', 16, 1);
        RETURN;
    END

    IF @PaymentType NOT IN ('Utility Bill', 'Mobile Top-up')
    BEGIN
        RAISERROR('Payment type must be Utility Bill or Mobile Top-up.', 16, 1);
        RETURN;
    END

    IF @PaymentType = 'Mobile Top-up'
       AND (LEN(@ConsumerNumber) <> 11 OR LEFT(@ConsumerNumber, 2) <> '03' OR @ConsumerNumber LIKE '%[^0-9]%')
    BEGIN
        RAISERROR('Mobile top-up number must be 11 digits and start with 03.', 16, 1);
        RETURN;
    END

    IF @Amount IS NULL OR @Amount <= 0
    BEGIN
        RAISERROR('Amount must be greater than 0.', 16, 1);
        RETURN;
    END

    SELECT @WalletStatus = Status, @WalletBalance = Balance
    FROM Wallet WHERE WalletID = @WalletID;
    IF @WalletStatus IS NULL
    BEGIN
        RAISERROR('Wallet not found.', 16, 1);
        RETURN;
    END
    IF @WalletStatus <> 'Active'
    BEGIN
        RAISERROR('This wallet is suspended.', 16, 1);
        RETURN;
    END
    IF @WalletBalance < @Amount
    BEGIN
        RAISERROR('Insufficient balance in the wallet.', 16, 1);
        RETURN;
    END

    SELECT @Category = Category FROM Biller WHERE BillerID = @BillerID;
    IF @Category IS NULL
    BEGIN
        RAISERROR('Biller not found.', 16, 1);
        RETURN;
    END

    IF @PaymentType = 'Mobile Top-up' AND @Category <> 'Mobile Network'
    BEGIN
        RAISERROR('Mobile Top-up can only be done with a Mobile Network operator.', 16, 1);
        RETURN;
    END
    IF @PaymentType = 'Utility Bill' AND @Category = 'Mobile Network'
    BEGIN
        RAISERROR('Please choose Mobile Top-up for a Mobile Network operator.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
        SELECT @NewID = ISNULL(MAX(BillPaymentID), 0) + 1 FROM Bill_Payment;
        UPDATE Wallet SET Balance = Balance - @Amount WHERE WalletID = @WalletID;
        INSERT INTO Bill_Payment
        VALUES (@NewID, @WalletID, @BillerID, LTRIM(RTRIM(@ConsumerNumber)), @PaymentType, @Amount, GETDATE(), 'Success');
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        DECLARE @Err NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@Err, 16, 1);
    END CATCH
END
GO

CREATE OR ALTER PROCEDURE usp_ViewBillPayments
AS
BEGIN
    SET NOCOUNT ON;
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
    ORDER BY bp.BillPaymentID DESC;
END
GO

CREATE OR ALTER PROCEDURE usp_SearchBillPayments
    @SearchText VARCHAR(100) = ''
AS
BEGIN
    SET NOCOUNT ON;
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
    WHERE CAST(bp.BillPaymentID AS VARCHAR(10)) = @SearchText
       OR u.FullName LIKE '%' + @SearchText + '%'
       OR bl.BillerName LIKE '%' + @SearchText + '%'
       OR bp.ConsumerNumber LIKE '%' + @SearchText + '%'
       OR bp.PaymentType LIKE '%' + @SearchText + '%'
       OR bp.Status LIKE '%' + @SearchText + '%'
    ORDER BY bp.BillPaymentID DESC;
END
GO


-- =====================================================================
--  MODULE 6 : REPORTS & DASHBOARD SUMMARY
-- =====================================================================

CREATE OR ALTER PROCEDURE usp_DashboardSummary
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        (SELECT COUNT(*) FROM Users)                 AS TotalUsers,
        (SELECT COUNT(*) FROM Wallet)                AS TotalWallets,
        (SELECT ISNULL(SUM(Balance), 0) FROM Wallet) AS TotalBalance,
        (SELECT COUNT(*) FROM Transactions)          AS TotalTransactions,
        (SELECT COUNT(*) FROM Bill_Payment)          AS TotalBillPayments;
END
GO

CREATE OR ALTER PROCEDURE usp_GetSystemReport
    @ReportType VARCHAR(30),
    @SearchText VARCHAR(100) = ''
AS
BEGIN
    SET NOCOUNT ON;
    SET @SearchText = ISNULL(LTRIM(RTRIM(@SearchText)), '');

    IF @ReportType = 'Transactions'
    BEGIN
        SELECT *
        FROM vw_TransactionReports
        WHERE @SearchText = ''
           OR CAST(TransactionID AS VARCHAR(10)) = @SearchText
           OR TransactionType LIKE '%' + @SearchText + '%'
           OR SenderName LIKE '%' + @SearchText + '%'
           OR ReceiverName LIKE '%' + @SearchText + '%'
           OR AgentName LIKE '%' + @SearchText + '%'
           OR BankAccount LIKE '%' + @SearchText + '%'
           OR Status LIKE '%' + @SearchText + '%'
        ORDER BY TransactionID DESC;
        RETURN;
    END

    IF @ReportType = 'UserActivity'
    BEGIN
        SELECT *
        FROM vw_UserActivityReports
        WHERE @SearchText = ''
           OR FullName LIKE '%' + @SearchText + '%'
           OR MobileNumber LIKE '%' + @SearchText + '%'
           OR ActivityType LIKE '%' + @SearchText + '%'
           OR IPAddress LIKE '%' + @SearchText + '%'
        ORDER BY LogID DESC;
        RETURN;
    END

    -- Default: WalletBalances
    SELECT *
    FROM vw_WalletBalanceReports
    WHERE @SearchText = ''
       OR CAST(WalletID AS VARCHAR(10)) = @SearchText
       OR FullName LIKE '%' + @SearchText + '%'
       OR MobileNumber LIKE '%' + @SearchText + '%'
       OR WalletTier LIKE '%' + @SearchText + '%'
       OR WalletStatus LIKE '%' + @SearchText + '%'
    ORDER BY Balance DESC;
END
GO


-- =====================================================================
--  TESTING / EXECUTION QUERIES (Select a line in SSMS and press F5)
-- =====================================================================
-- Valid tests:
-- EXEC usp_LoginUser '03111000111', '8919';
-- EXEC usp_DashboardSummary;
-- EXEC usp_ViewUsers;
-- EXEC usp_CashIn 2, 1, 500.00, 'Agent deposit test';
-- EXEC usp_CashOut 2, 1, 200.00, 'Agent withdrawal test';
-- EXEC usp_WalletTransfer 1, 2, 300.00, 'Send', 'Test money transfer';
-- EXEC usp_BankTransfer 1, 1, 1000.00, 'Test HBL transfer';
-- EXEC usp_PayBill 1, 12, '03011234567', 'Mobile Top-up', 100.00;
-- EXEC usp_GetSystemReport 'Transactions', '';
-- EXEC usp_GetSystemReport 'UserActivity', '';
-- EXEC usp_GetSystemReport 'WalletBalances', '';

-- Invalid input / validation tests:
-- EXEC usp_LoginUser '03111000111', '0000';               -- Wrong PIN
-- EXEC usp_WalletTransfer 1, 1, 500.00, 'Send';           -- Same sender & receiver wallet
-- EXEC usp_CashOut 6, 1, 999999.00;                       -- Insufficient balance
-- EXEC usp_PayBill 1, 1, '03011234567', 'Mobile Top-up', 100.00; -- Utility biller for Mobile Top-up
