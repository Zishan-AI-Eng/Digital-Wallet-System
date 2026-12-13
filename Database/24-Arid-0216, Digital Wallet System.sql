-- =====================================================================
--  Project  : Digital Wallet System (EasyPaisa-like Mobile Wallet)
--  Course   : Advance Database Management System
--  Students : Zeeshan Khan (24-Arid-0216), Qamar ud Din (24-Arid-0169)
--  Section  : AI-6A        Semester : 6th
--  Software : Microsoft SQL Server (SSMS)
-- =====================================================================

-- Step 1: Recreate a fresh DigitalWalletDB database
USE master;
GO

IF DB_ID('DigitalWalletDB') IS NOT NULL
BEGIN
    ALTER DATABASE DigitalWalletDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DigitalWalletDB;
END
GO

CREATE DATABASE DigitalWalletDB;
GO

USE DigitalWalletDB;
GO

-- =====================================================================
-- Step 2: Create the 8 relational tables with constraints
-- =====================================================================

-- Table 1: Users
CREATE TABLE Users (
    UserID           INT PRIMARY KEY,
    FullName         VARCHAR(100) NOT NULL,
    MobileNumber     VARCHAR(11)  NOT NULL UNIQUE,
    Email            VARCHAR(100) NOT NULL UNIQUE,
    CNIC             VARCHAR(15)  NOT NULL UNIQUE,
    PIN_Password     VARCHAR(20)  NOT NULL,
    Role             VARCHAR(10)  NOT NULL CHECK (Role IN ('Admin', 'Customer')),
    RegistrationDate DATE         NOT NULL,
    Status           VARCHAR(10)  NOT NULL CHECK (Status IN ('Active', 'Blocked'))
);

-- Table 2: Wallet (one user has one wallet)
CREATE TABLE Wallet (
    WalletID    INT PRIMARY KEY,
    UserID      INT           NOT NULL UNIQUE,
    Balance     DECIMAL(12,2) NOT NULL CHECK (Balance >= 0),
    CreatedDate DATE          NOT NULL,
    Status      VARCHAR(10)   NOT NULL CHECK (Status IN ('Active', 'Suspended')),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Table 3: Bank_Account
CREATE TABLE Bank_Account (
    BankAccountID INT PRIMARY KEY,
    UserID        INT          NOT NULL,
    BankName      VARCHAR(50)  NOT NULL,
    AccountNumber VARCHAR(20)  NOT NULL UNIQUE,
    AccountTitle  VARCHAR(100) NOT NULL,
    IBAN          VARCHAR(24)  NOT NULL UNIQUE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- Table 4: Agent (franchise cash-in / cash-out points)
CREATE TABLE Agent (
    AgentID        INT PRIMARY KEY,
    AgentName      VARCHAR(100) NOT NULL,
    MobileNumber   VARCHAR(11)  NOT NULL UNIQUE,
    ShopLocation   VARCHAR(150) NOT NULL,
    CommissionRate DECIMAL(5,2) NOT NULL CHECK (CommissionRate >= 0 AND CommissionRate <= 100),
    Status         VARCHAR(10)  NOT NULL CHECK (Status IN ('Active', 'Inactive'))
);

-- Table 5: Biller (utility & telecom companies)
CREATE TABLE Biller (
    BillerID   INT PRIMARY KEY,
    BillerName VARCHAR(50) NOT NULL UNIQUE,
    BillerType VARCHAR(10) NOT NULL CHECK (BillerType IN ('Utility', 'Telecom')),
    Category   VARCHAR(30) NOT NULL CHECK (Category IN ('Electricity', 'Gas', 'Water', 'Internet', 'Mobile Network'))
);

-- Table 6: Transactions (Send, Receive, Bank Transfer, Cash-in, Cash-out)
CREATE TABLE Transactions (
    TransactionID    INT PRIMARY KEY,
    SenderWalletID   INT,
    ReceiverWalletID INT,
    BankAccountID    INT,
    AgentID          INT,
    TransactionType  VARCHAR(20)   NOT NULL CHECK (TransactionType IN ('Send', 'Receive', 'Bank Transfer', 'Cash-in', 'Cash-out')),
    Amount           DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    TransactionDate  DATETIME      NOT NULL,
    Status           VARCHAR(10)   NOT NULL CHECK (Status IN ('Success', 'Failed', 'Pending')),
    Description      VARCHAR(200),
    FOREIGN KEY (SenderWalletID)   REFERENCES Wallet(WalletID),
    FOREIGN KEY (ReceiverWalletID) REFERENCES Wallet(WalletID),
    FOREIGN KEY (BankAccountID)    REFERENCES Bank_Account(BankAccountID),
    FOREIGN KEY (AgentID)          REFERENCES Agent(AgentID)
);

-- Table 7: Bill_Payment (Utility Bills & Mobile Top-ups)
CREATE TABLE Bill_Payment (
    BillPaymentID  INT PRIMARY KEY,
    WalletID       INT           NOT NULL,
    BillerID       INT           NOT NULL,
    ConsumerNumber VARCHAR(20)   NOT NULL,
    PaymentType    VARCHAR(20)   NOT NULL CHECK (PaymentType IN ('Utility Bill', 'Mobile Top-up')),
    Amount         DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    PaymentDate    DATETIME      NOT NULL,
    Status         VARCHAR(10)   NOT NULL CHECK (Status IN ('Success', 'Failed', 'Pending')),
    FOREIGN KEY (WalletID) REFERENCES Wallet(WalletID),
    FOREIGN KEY (BillerID) REFERENCES Biller(BillerID)
);

-- Table 8: User_Activity_Log
CREATE TABLE User_Activity_Log (
    LogID        INT PRIMARY KEY,
    UserID       INT         NOT NULL,
    ActivityType VARCHAR(30) NOT NULL CHECK (ActivityType IN ('Login', 'Logout', 'Registration', 'Profile Update', 'PIN Change', 'Failed Login')),
    ActivityDate DATETIME    NOT NULL,
    IPAddress    VARCHAR(45) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO

-- =====================================================================
-- Step 3: Insert seed data (20+ records in every table)
-- =====================================================================

-- Users (20 records)
INSERT INTO Users VALUES (1, 'Zeeshan Khan', '03111000111', 'zeeshan.khan@gmail.com', '37405-1037731-2', '8919', 'Admin', '2026-01-04', 'Active');
INSERT INTO Users VALUES (2, 'Qamar ud Din', '03211000222', 'qamar.ud.din@gmail.com', '37405-1075462-1', '7838', 'Customer', '2026-01-07', 'Active');
INSERT INTO Users VALUES (3, 'Ali Raza', '03331000333', 'ali.raza@gmail.com', '37405-1113193-2', '6757', 'Customer', '2026-01-10', 'Active');
INSERT INTO Users VALUES (4, 'Ahmed Hassan', '03451000444', 'ahmed.hassan@gmail.com', '37405-1150924-1', '5676', 'Customer', '2026-01-13', 'Active');
INSERT INTO Users VALUES (5, 'Fatima Noor', '03001000555', 'fatima.noor@gmail.com', '37405-1188655-2', '4595', 'Customer', '2026-01-16', 'Active');
INSERT INTO Users VALUES (6, 'Ayesha Siddiqui', '03111000666', 'ayesha.siddiqui@gmail.com', '37405-1226386-1', '3514', 'Customer', '2026-01-19', 'Active');
INSERT INTO Users VALUES (7, 'Usman Tariq', '03211000777', 'usman.tariq@gmail.com', '37405-1264117-2', '2433', 'Customer', '2026-01-22', 'Active');
INSERT INTO Users VALUES (8, 'Hina Malik', '03331000888', 'hina.malik@gmail.com', '37405-1301848-1', '1352', 'Customer', '2026-01-25', 'Active');
INSERT INTO Users VALUES (9, 'Bilal Ahmed', '03451000999', 'bilal.ahmed@gmail.com', '37405-1339579-2', '9271', 'Customer', '2026-01-28', 'Active');
INSERT INTO Users VALUES (10, 'Sara Khan', '03001001110', 'sara.khan@gmail.com', '37405-1377310-1', '8190', 'Customer', '2026-01-31', 'Active');
INSERT INTO Users VALUES (11, 'Hamza Yousaf', '03111001221', 'hamza.yousaf@gmail.com', '37405-1415041-2', '7109', 'Customer', '2026-02-03', 'Active');
INSERT INTO Users VALUES (12, 'Zainab Shah', '03211001332', 'zainab.shah@gmail.com', '37405-1452772-1', '6028', 'Customer', '2026-02-06', 'Active');
INSERT INTO Users VALUES (13, 'Imran Abbasi', '03331001443', 'imran.abbasi@gmail.com', '37405-1490503-2', '4947', 'Customer', '2026-02-09', 'Active');
INSERT INTO Users VALUES (14, 'Maryam Iqbal', '03451001554', 'maryam.iqbal@gmail.com', '37405-1528234-1', '3866', 'Customer', '2026-02-12', 'Active');
INSERT INTO Users VALUES (15, 'Faisal Mehmood', '03001001665', 'faisal.mehmood@gmail.com', '37405-1565965-2', '2785', 'Customer', '2026-02-15', 'Active');
INSERT INTO Users VALUES (16, 'Nimra Aslam', '03111001776', 'nimra.aslam@gmail.com', '37405-1603696-1', '1704', 'Customer', '2026-02-18', 'Active');
INSERT INTO Users VALUES (17, 'Kamran Butt', '03211001887', 'kamran.butt@gmail.com', '37405-1641427-2', '9623', 'Customer', '2026-02-21', 'Active');
INSERT INTO Users VALUES (18, 'Sana Javed', '03331001998', 'sana.javed@gmail.com', '37405-1679158-1', '8542', 'Customer', '2026-02-24', 'Active');
INSERT INTO Users VALUES (19, 'Talha Rehman', '03451002109', 'talha.rehman@gmail.com', '37405-1716889-2', '7461', 'Customer', '2026-02-27', 'Blocked');
INSERT INTO Users VALUES (20, 'Rabia Nawaz', '03001002220', 'rabia.nawaz@gmail.com', '37405-1754620-1', '6380', 'Customer', '2026-03-02', 'Active');

-- Wallet (20 records)
INSERT INTO Wallet VALUES (1, 1, 45000.00, '2026-01-04', 'Active');
INSERT INTO Wallet VALUES (2, 2, 12500.00, '2026-01-07', 'Active');
INSERT INTO Wallet VALUES (3, 3, 38200.50, '2026-01-10', 'Active');
INSERT INTO Wallet VALUES (4, 4, 9800.00, '2026-01-13', 'Active');
INSERT INTO Wallet VALUES (5, 5, 27650.00, '2026-01-16', 'Active');
INSERT INTO Wallet VALUES (6, 6, 5400.00, '2026-01-19', 'Active');
INSERT INTO Wallet VALUES (7, 7, 18900.00, '2026-01-22', 'Active');
INSERT INTO Wallet VALUES (8, 8, 7200.00, '2026-01-25', 'Active');
INSERT INTO Wallet VALUES (9, 9, 33100.00, '2026-01-28', 'Active');
INSERT INTO Wallet VALUES (10, 10, 15250.00, '2026-01-31', 'Active');
INSERT INTO Wallet VALUES (11, 11, 8800.00, '2026-02-03', 'Active');
INSERT INTO Wallet VALUES (12, 12, 21400.00, '2026-02-06', 'Active');
INSERT INTO Wallet VALUES (13, 13, 6300.00, '2026-02-09', 'Active');
INSERT INTO Wallet VALUES (14, 14, 11750.00, '2026-02-12', 'Active');
INSERT INTO Wallet VALUES (15, 15, 29900.00, '2026-02-15', 'Active');
INSERT INTO Wallet VALUES (16, 16, 4100.00, '2026-02-18', 'Active');
INSERT INTO Wallet VALUES (17, 17, 16800.00, '2026-02-21', 'Active');
INSERT INTO Wallet VALUES (18, 18, 9500.00, '2026-02-24', 'Active');
INSERT INTO Wallet VALUES (19, 19, 2300.00, '2026-02-27', 'Suspended');
INSERT INTO Wallet VALUES (20, 20, 13600.00, '2026-03-02', 'Active');

-- Bank_Account (20 records)
INSERT INTO Bank_Account VALUES (1, 1, 'HBL', '1000000987654321', 'Zeeshan Khan', 'PK21HABB1000000987654321');
INSERT INTO Bank_Account VALUES (2, 2, 'UBL', '1000001975308642', 'Qamar ud Din', 'PK22UNIL1000001975308642');
INSERT INTO Bank_Account VALUES (3, 3, 'MCB Bank', '1000002962962963', 'Ali Raza', 'PK23MUCB1000002962962963');
INSERT INTO Bank_Account VALUES (4, 4, 'Allied Bank', '1000003950617284', 'Ahmed Hassan', 'PK24ABPA1000003950617284');
INSERT INTO Bank_Account VALUES (5, 5, 'Meezan Bank', '1000004938271605', 'Fatima Noor', 'PK25MEZN1000004938271605');
INSERT INTO Bank_Account VALUES (6, 6, 'Bank Alfalah', '1000005925925926', 'Ayesha Siddiqui', 'PK26ALFH1000005925925926');
INSERT INTO Bank_Account VALUES (7, 7, 'Standard Chartered', '1000006913580247', 'Usman Tariq', 'PK27SCBL1000006913580247');
INSERT INTO Bank_Account VALUES (8, 8, 'Askari Bank', '1000007901234568', 'Hina Malik', 'PK28ASCM1000007901234568');
INSERT INTO Bank_Account VALUES (9, 9, 'Faysal Bank', '1000008888888889', 'Bilal Ahmed', 'PK29FAYS1000008888888889');
INSERT INTO Bank_Account VALUES (10, 10, 'Bank of Punjab', '1000009876543210', 'Sara Khan', 'PK30BPUN1000009876543210');
INSERT INTO Bank_Account VALUES (11, 11, 'Habib Metropolitan', '1000010864197531', 'Hamza Yousaf', 'PK31MPBL1000010864197531');
INSERT INTO Bank_Account VALUES (12, 12, 'JS Bank', '1000011851851852', 'Zainab Shah', 'PK32JSBL1000011851851852');
INSERT INTO Bank_Account VALUES (13, 13, 'Soneri Bank', '1000012839506173', 'Imran Abbasi', 'PK33SONE1000012839506173');
INSERT INTO Bank_Account VALUES (14, 14, 'National Bank of Pakistan', '1000013827160494', 'Maryam Iqbal', 'PK34NBPA1000013827160494');
INSERT INTO Bank_Account VALUES (15, 15, 'Silk Bank', '1000014814814815', 'Faisal Mehmood', 'PK35SILK1000014814814815');
INSERT INTO Bank_Account VALUES (16, 16, 'Bank Islami', '1000015802469136', 'Nimra Aslam', 'PK36BKIP1000015802469136');
INSERT INTO Bank_Account VALUES (17, 17, 'Dubai Islamic Bank', '1000016790123457', 'Kamran Butt', 'PK37DUIB1000016790123457');
INSERT INTO Bank_Account VALUES (18, 18, 'Summit Bank', '1000017777777778', 'Sana Javed', 'PK38SUMB1000017777777778');
INSERT INTO Bank_Account VALUES (19, 19, 'Samba Bank', '1000018765432099', 'Talha Rehman', 'PK39SAMB1000018765432099');
INSERT INTO Bank_Account VALUES (20, 20, 'Bank Al Habib', '1000019753086420', 'Rabia Nawaz', 'PK40BAHL1000019753086420');

-- Agent (20 records)
INSERT INTO Agent VALUES (1, 'Rehman Mobile Franchise', '03332000173', 'Shop 12, Saddar, Rawalpindi', 0.70, 'Active');
INSERT INTO Agent VALUES (2, 'Al-Madina Communication', '03452000346', 'Raja Bazaar, Rawalpindi', 0.90, 'Active');
INSERT INTO Agent VALUES (3, 'City Cash Point', '03002000519', 'Bank Road, Rawalpindi', 1.10, 'Active');
INSERT INTO Agent VALUES (4, 'Bismillah Telecom', '03112000692', 'Murree Road, Rawalpindi', 1.30, 'Active');
INSERT INTO Agent VALUES (5, 'Khan Easy Load Center', '03212000865', 'Satellite Town, Rawalpindi', 1.50, 'Active');
INSERT INTO Agent VALUES (6, 'Sadiq Mobile Mart', '03332001038', 'Commercial Market, Rawalpindi', 0.50, 'Active');
INSERT INTO Agent VALUES (7, 'Pindi Digital Point', '03452001211', 'Bahria Town Phase 4, Rawalpindi', 0.70, 'Active');
INSERT INTO Agent VALUES (8, 'Green Valley Franchise', '03002001384', 'Chaklala Scheme 3, Rawalpindi', 0.90, 'Active');
INSERT INTO Agent VALUES (9, 'Saddar Cash Corner', '03112001557', 'Westridge 1, Rawalpindi', 1.10, 'Active');
INSERT INTO Agent VALUES (10, 'Raja Bazaar Load Shop', '03212001730', 'Adyala Road, Rawalpindi', 1.30, 'Inactive');
INSERT INTO Agent VALUES (11, 'Bahria Town Easy Point', '03332001903', 'Peshawar Road, Rawalpindi', 1.50, 'Active');
INSERT INTO Agent VALUES (12, 'Commercial Market Agent', '03452002076', 'Committee Chowk, Rawalpindi', 0.50, 'Active');
INSERT INTO Agent VALUES (13, 'Satellite Town Cash Hub', '03002002249', 'I-8 Markaz, Islamabad', 0.70, 'Active');
INSERT INTO Agent VALUES (14, 'Chaklala Mobile Center', '03112002422', 'F-10 Markaz, Islamabad', 0.90, 'Active');
INSERT INTO Agent VALUES (15, 'Westridge Load Point', '03212002595', 'G-9 Markaz, Islamabad', 1.10, 'Active');
INSERT INTO Agent VALUES (16, 'Murree Road Franchise', '03332002768', 'Blue Area, Islamabad', 1.30, 'Active');
INSERT INTO Agent VALUES (17, 'Adyala Road Agent', '03452002941', 'Gulzar-e-Quaid, Rawalpindi', 1.50, 'Active');
INSERT INTO Agent VALUES (18, 'Gulzar-e-Quaid Point', '03002003114', 'Dhoke Kala Khan, Rawalpindi', 0.50, 'Inactive');
INSERT INTO Agent VALUES (19, 'Peshawar Road Cash Shop', '03112003287', 'Tench Bhatta, Rawalpindi', 0.70, 'Active');
INSERT INTO Agent VALUES (20, 'Committee Chowk Agent', '03212003460', 'Liaqat Bagh, Rawalpindi', 0.90, 'Active');

-- Biller (20 records)
INSERT INTO Biller VALUES (1, 'K-Electric', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (2, 'LESCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (3, 'IESCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (4, 'FESCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (5, 'MEPCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (6, 'SNGPL', 'Utility', 'Gas');
INSERT INTO Biller VALUES (7, 'SSGC', 'Utility', 'Gas');
INSERT INTO Biller VALUES (8, 'WASA Rawalpindi', 'Utility', 'Water');
INSERT INTO Biller VALUES (9, 'PTCL', 'Telecom', 'Internet');
INSERT INTO Biller VALUES (10, 'StormFiber', 'Telecom', 'Internet');
INSERT INTO Biller VALUES (11, 'Nayatel', 'Telecom', 'Internet');
INSERT INTO Biller VALUES (12, 'Jazz', 'Telecom', 'Mobile Network');
INSERT INTO Biller VALUES (13, 'Zong', 'Telecom', 'Mobile Network');
INSERT INTO Biller VALUES (14, 'Telenor', 'Telecom', 'Mobile Network');
INSERT INTO Biller VALUES (15, 'Ufone', 'Telecom', 'Mobile Network');
INSERT INTO Biller VALUES (16, 'SCOM', 'Telecom', 'Mobile Network');
INSERT INTO Biller VALUES (17, 'Wateen', 'Telecom', 'Internet');
INSERT INTO Biller VALUES (18, 'PESCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (19, 'HESCO', 'Utility', 'Electricity');
INSERT INTO Biller VALUES (20, 'QESCO', 'Utility', 'Electricity');

-- Transactions (29 records)
INSERT INTO Transactions VALUES (1, NULL, 1, NULL, 1, 'Cash-in', 10000.00, '2026-03-11 10:07:00', 'Success', 'Cash deposit');
INSERT INTO Transactions VALUES (2, NULL, 2, NULL, 2, 'Cash-in', 5000.00, '2026-03-12 11:14:00', 'Success', 'Cash deposit');
INSERT INTO Transactions VALUES (3, NULL, 3, NULL, 3, 'Cash-in', 20000.00, '2026-03-13 12:21:00', 'Success', 'Cash deposit');
INSERT INTO Transactions VALUES (4, NULL, 4, NULL, 4, 'Cash-in', 7500.00, '2026-03-14 13:28:00', 'Success', 'Cash deposit');
INSERT INTO Transactions VALUES (5, NULL, 5, NULL, 5, 'Cash-in', 15000.00, '2026-03-15 14:35:00', 'Success', 'Cash deposit');
INSERT INTO Transactions VALUES (6, NULL, 6, NULL, 6, 'Cash-in', 3000.00, '2026-03-16 15:42:00', 'Failed', 'Agent network error');
INSERT INTO Transactions VALUES (7, 1, 3, NULL, NULL, 'Send', 2500.00, '2026-03-17 16:49:00', 'Success', 'Rent share');
INSERT INTO Transactions VALUES (8, 2, 4, NULL, NULL, 'Send', 1200.00, '2026-03-18 17:56:00', 'Success', 'Lunch payment');
INSERT INTO Transactions VALUES (9, 3, 5, NULL, NULL, 'Send', 800.00, '2026-03-19 18:03:00', 'Success', 'Book payment');
INSERT INTO Transactions VALUES (10, 4, 6, NULL, NULL, 'Send', 3500.00, '2026-03-20 19:10:00', 'Success', 'Gift');
INSERT INTO Transactions VALUES (11, 5, 7, NULL, NULL, 'Send', 600.00, '2026-03-21 09:17:00', 'Success', 'Mobile repair');
INSERT INTO Transactions VALUES (12, 7, 8, NULL, NULL, 'Send', 1500.00, '2026-03-22 10:24:00', 'Success', 'Loan return');
INSERT INTO Transactions VALUES (13, 8, 9, NULL, NULL, 'Send', 2200.00, '2026-03-23 11:31:00', 'Success', 'Tuition fee');
INSERT INTO Transactions VALUES (14, 9, 10, NULL, NULL, 'Send', 900.00, '2026-03-24 12:38:00', 'Pending', 'Groceries');
INSERT INTO Transactions VALUES (15, 10, 11, NULL, NULL, 'Send', 4000.00, '2026-03-25 13:45:00', 'Success', 'Project payment');
INSERT INTO Transactions VALUES (16, 11, 12, NULL, NULL, 'Send', 350.00, '2026-03-26 14:52:00', 'Success', 'Snacks');
INSERT INTO Transactions VALUES (17, 15, 16, NULL, NULL, 'Send', 1750.00, '2026-03-27 15:59:00', 'Success', 'Shopping');
INSERT INTO Transactions VALUES (18, 17, 18, NULL, NULL, 'Send', 2600.00, '2026-03-28 16:06:00', 'Success', 'Event contribution');
INSERT INTO Transactions VALUES (19, 19, 20, NULL, NULL, 'Send', 1000.00, '2026-03-29 17:13:00', 'Failed', 'Wallet suspended');
INSERT INTO Transactions VALUES (20, 12, 13, NULL, NULL, 'Receive', 1800.00, '2026-03-30 18:20:00', 'Success', 'Money received');
INSERT INTO Transactions VALUES (21, 13, 14, NULL, NULL, 'Receive', 2750.00, '2026-03-31 19:27:00', 'Success', 'Money received');
INSERT INTO Transactions VALUES (22, 3, NULL, 3, NULL, 'Bank Transfer', 5000.00, '2026-04-01 09:34:00', 'Success', 'Transfer to bank account');
INSERT INTO Transactions VALUES (23, 5, NULL, 5, NULL, 'Bank Transfer', 12000.00, '2026-04-02 10:41:00', 'Success', 'Transfer to bank account');
INSERT INTO Transactions VALUES (24, 7, NULL, 7, NULL, 'Bank Transfer', 3000.00, '2026-04-03 11:48:00', 'Success', 'Transfer to bank account');
INSERT INTO Transactions VALUES (25, 9, NULL, 9, NULL, 'Bank Transfer', 8000.00, '2026-04-04 12:55:00', 'Failed', 'Transfer to bank account');
INSERT INTO Transactions VALUES (26, 11, NULL, 11, NULL, 'Bank Transfer', 6500.00, '2026-04-05 13:02:00', 'Success', 'Transfer to bank account');
INSERT INTO Transactions VALUES (27, 2, NULL, NULL, 7, 'Cash-out', 2000.00, '2026-04-06 14:09:00', 'Success', 'Cash withdrawal');
INSERT INTO Transactions VALUES (28, 4, NULL, NULL, 8, 'Cash-out', 1000.00, '2026-04-07 15:16:00', 'Success', 'Cash withdrawal');
INSERT INTO Transactions VALUES (29, 6, NULL, NULL, 9, 'Cash-out', 500.00, '2026-04-08 16:23:00', 'Success', 'Cash withdrawal');

-- Bill_Payment (20 records)
INSERT INTO Bill_Payment VALUES (1, 1, 1, '0400123456789', 'Utility Bill', 6850.00, '2026-04-06 11:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (2, 2, 12, '03011234567', 'Mobile Top-up', 500.00, '2026-04-11 12:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (3, 3, 3, '1234567890123', 'Utility Bill', 4520.50, '2026-04-16 13:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (4, 4, 13, '03121234567', 'Mobile Top-up', 300.00, '2026-04-21 14:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (5, 5, 6, '8801234567', 'Utility Bill', 1890.00, '2026-04-26 15:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (6, 6, 14, '03451234567', 'Mobile Top-up', 1000.00, '2026-05-01 16:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (7, 7, 8, 'WASA-77821', 'Utility Bill', 950.00, '2026-05-06 17:30:00', 'Pending');
INSERT INTO Bill_Payment VALUES (8, 8, 9, '0513245678', 'Utility Bill', 3200.00, '2026-05-11 10:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (9, 9, 15, '03331234567', 'Mobile Top-up', 200.00, '2026-05-16 11:30:00', 'Failed');
INSERT INTO Bill_Payment VALUES (10, 10, 2, '0987654321098', 'Utility Bill', 7420.75, '2026-05-21 12:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (11, 11, 11, 'NYT-556677', 'Utility Bill', 2999.00, '2026-05-26 13:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (12, 12, 12, '03019876543', 'Mobile Top-up', 750.00, '2026-05-31 14:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (13, 13, 4, '4455667788990', 'Utility Bill', 5310.00, '2026-06-05 15:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (14, 14, 7, 'SS-3344556', 'Utility Bill', 1420.00, '2026-06-10 16:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (15, 15, 10, 'STF-889900', 'Utility Bill', 3499.00, '2026-06-15 17:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (16, 16, 16, '03471234567', 'Mobile Top-up', 400.00, '2026-06-20 10:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (17, 17, 5, '5566778899001', 'Utility Bill', 8125.00, '2026-06-25 11:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (18, 18, 13, '03139988776', 'Mobile Top-up', 600.00, '2026-06-30 12:30:00', 'Success');
INSERT INTO Bill_Payment VALUES (19, 15, 18, '6677889900112', 'Utility Bill', 2760.00, '2026-07-05 13:30:00', 'Failed');
INSERT INTO Bill_Payment VALUES (20, 20, 17, 'WTN-112233', 'Utility Bill', 2500.00, '2026-07-10 14:30:00', 'Pending');

-- User_Activity_Log (26 records)
INSERT INTO User_Activity_Log VALUES (1, 1, 'Registration', '2026-01-04 10:00:00', '39.32.11.8');
INSERT INTO User_Activity_Log VALUES (2, 2, 'Registration', '2026-01-07 10:00:00', '39.32.12.15');
INSERT INTO User_Activity_Log VALUES (3, 3, 'Registration', '2026-01-10 10:00:00', '39.32.13.22');
INSERT INTO User_Activity_Log VALUES (4, 4, 'Registration', '2026-01-13 10:00:00', '39.32.14.29');
INSERT INTO User_Activity_Log VALUES (5, 5, 'Registration', '2026-01-16 10:00:00', '39.32.15.36');
INSERT INTO User_Activity_Log VALUES (6, 6, 'Registration', '2026-01-19 10:00:00', '39.32.16.43');
INSERT INTO User_Activity_Log VALUES (7, 7, 'Registration', '2026-01-22 10:00:00', '39.32.17.50');
INSERT INTO User_Activity_Log VALUES (8, 8, 'Registration', '2026-01-25 10:00:00', '39.32.18.57');
INSERT INTO User_Activity_Log VALUES (9, 9, 'Registration', '2026-01-28 10:00:00', '39.32.19.64');
INSERT INTO User_Activity_Log VALUES (10, 10, 'Registration', '2026-01-31 10:00:00', '39.32.20.71');
INSERT INTO User_Activity_Log VALUES (11, 1, 'Login', '2026-03-06 08:16:00', '39.32.11.8');
INSERT INTO User_Activity_Log VALUES (12, 2, 'Login', '2026-03-07 08:17:00', '39.32.12.15');
INSERT INTO User_Activity_Log VALUES (13, 3, 'Login', '2026-03-08 08:18:00', '39.32.13.22');
INSERT INTO User_Activity_Log VALUES (14, 4, 'Login', '2026-03-09 08:19:00', '39.32.14.29');
INSERT INTO User_Activity_Log VALUES (15, 5, 'Login', '2026-03-10 08:20:00', '39.32.15.36');
INSERT INTO User_Activity_Log VALUES (16, 6, 'Login', '2026-03-11 08:21:00', '39.32.16.43');
INSERT INTO User_Activity_Log VALUES (17, 7, 'Login', '2026-03-12 08:22:00', '39.32.17.50');
INSERT INTO User_Activity_Log VALUES (18, 8, 'Login', '2026-03-13 08:23:00', '39.32.18.57');
INSERT INTO User_Activity_Log VALUES (19, 9, 'Login', '2026-03-14 08:24:00', '39.32.19.64');
INSERT INTO User_Activity_Log VALUES (20, 10, 'Login', '2026-03-15 08:25:00', '39.32.20.71');
INSERT INTO User_Activity_Log VALUES (21, 2, 'Profile Update', '2026-03-20 14:05:00', '39.32.12.15');
INSERT INTO User_Activity_Log VALUES (22, 5, 'Profile Update', '2026-03-22 16:40:00', '39.32.15.36');
INSERT INTO User_Activity_Log VALUES (23, 3, 'PIN Change', '2026-03-25 11:10:00', '39.32.13.22');
INSERT INTO User_Activity_Log VALUES (24, 19, 'Failed Login', '2026-04-02 23:55:00', '39.32.29.134');
INSERT INTO User_Activity_Log VALUES (25, 1, 'Logout', '2026-03-26 18:00:00', '39.32.11.8');
INSERT INTO User_Activity_Log VALUES (26, 19, 'Failed Login', '2026-04-02 23:58:00', '39.32.29.134');
GO

-- =====================================================================
-- Step 4: Create Views (used by the Reports Screen & Transaction Views)
-- =====================================================================

-- View 1: Transaction Reports View
CREATE OR ALTER VIEW vw_TransactionReports
AS
SELECT t.TransactionID,
       t.TransactionType,
       ISNULL(us.FullName, '-') AS SenderName,
       ISNULL(ur.FullName, '-') AS ReceiverName,
       ISNULL(a.AgentName, '-') AS AgentName,
       ISNULL(b.BankName + ' (' + b.AccountNumber + ')', '-') AS BankAccount,
       t.Amount,
       t.TransactionDate,
       t.Status,
       ISNULL(t.Description, '') AS Description
FROM Transactions t
LEFT JOIN Wallet ws      ON t.SenderWalletID = ws.WalletID
LEFT JOIN Users us       ON ws.UserID = us.UserID
LEFT JOIN Wallet wr      ON t.ReceiverWalletID = wr.WalletID
LEFT JOIN Users ur       ON wr.UserID = ur.UserID
LEFT JOIN Agent a        ON t.AgentID = a.AgentID
LEFT JOIN Bank_Account b ON t.BankAccountID = b.BankAccountID;
GO

-- View 2: User Activity Reports View
CREATE OR ALTER VIEW vw_UserActivityReports
AS
SELECT l.LogID,
       l.UserID,
       u.FullName,
       u.MobileNumber,
       u.Role,
       l.ActivityType,
       l.ActivityDate,
       l.IPAddress
FROM User_Activity_Log l
JOIN Users u ON l.UserID = u.UserID;
GO

-- View 3: Wallet Balances Report View
CREATE OR ALTER VIEW vw_WalletBalanceReports
AS
SELECT w.WalletID,
       w.UserID,
       u.FullName,
       u.MobileNumber,
       u.Status AS UserStatus,
       w.Balance,
       CASE
           WHEN w.Status = 'Suspended' THEN 'Suspended'
           WHEN w.Balance >= 25000.00  THEN 'Platinum'
           WHEN w.Balance >= 10000.00  THEN 'Gold'
           ELSE 'Standard'
       END AS WalletTier,
       w.CreatedDate,
       w.Status AS WalletStatus
FROM Wallet w
JOIN Users u ON w.UserID = u.UserID;
GO

-- =====================================================================
-- Step 5: Create Triggers (Audit Logging & Admin Account Protection)
-- =====================================================================

-- Trigger 1: Automatically logs Registration, Profile Update, and PIN Change in User_Activity_Log
CREATE OR ALTER TRIGGER trg_AuditUserChanges
ON Users
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @BaseLogID INT;
    SELECT @BaseLogID = ISNULL(MAX(LogID), 0) FROM User_Activity_Log;

    -- Case A: New user registered (INSERT only)
    IF NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO User_Activity_Log (LogID, UserID, ActivityType, ActivityDate, IPAddress)
        SELECT @BaseLogID + ROW_NUMBER() OVER (ORDER BY i.UserID),
               i.UserID,
               'Registration',
               GETDATE(),
               '127.0.0.1'
        FROM inserted i;
    END
    -- Case B: Existing user modified (UPDATE)
    ELSE
    BEGIN
        INSERT INTO User_Activity_Log (LogID, UserID, ActivityType, ActivityDate, IPAddress)
        SELECT @BaseLogID + ROW_NUMBER() OVER (ORDER BY i.UserID),
               i.UserID,
               CASE WHEN i.PIN_Password <> d.PIN_Password THEN 'PIN Change' ELSE 'Profile Update' END,
               GETDATE(),
               '127.0.0.1'
        FROM inserted i
        JOIN deleted d ON i.UserID = d.UserID;
    END
END
GO

-- Trigger 2: Protects the primary system Admin (UserID = 1) or last active Admin from deletion
CREATE OR ALTER TRIGGER trg_ProtectAdminAccount
ON Users
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM deleted WHERE UserID = 1)
       OR NOT EXISTS (SELECT 1 FROM Users WHERE Role = 'Admin' AND Status = 'Active')
    BEGIN
        RAISERROR('Cannot delete the primary or last active Admin account.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END
GO
