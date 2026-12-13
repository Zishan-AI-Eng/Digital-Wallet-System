-- =====================================================================
--  COMPLETE MASTER SQL SCRIPT (All-in-One Submission File)
--  Project  : Digital Wallet System (EasyPaisa-like Mobile Wallet)
--  Students : Zeeshan Khan (24-Arid-0216), Qamar ud Din (24-Arid-0169)
--  Contains : Database Creation, 8 Tables, Constraints, 20+ Seed Data,
--             3 Views, 2 Triggers, 10 Functions, 27 Stored Procedures,
--             and Execution/Testing Queries.
-- =====================================================================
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

GO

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

GO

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
