# Digital Wallet System (EasyPaisa-like Mobile Wallet Platform)

**Course:** Advance Database Management System (6th Semester, Section AI-6A)  
**Students:** Zeeshan Khan (`24-Arid-0216`) | Qamar ud Din (`24-Arid-0169`)  
**Tech Stack:** C# Windows Forms (.NET 10) + Microsoft SQL Server (T-SQL)

---

## 1. Project Overview & System Flow
A complete 2-tier desktop management and operations application for a Digital Wallet System, where all business validations, financial transactions, and reporting run through SQL Server **Stored Procedures**, **Functions**, **Views**, and **Triggers**.

1. **Login Screen (`frmLogin`)** — Admin authentication using Mobile Number & PIN (`usp_LoginUser`), with login/failed-login activity logging.
2. **Dashboard (`frmDashboard`)** — Real-time KPI summary cards (`usp_DashboardSummary`) and navigation across all core modules.
3. **User Management (`frmUsers`)** — Register new users, view user directory, edit profiles/PINs, delete users, and search (`usp_InsertUser`, `usp_ViewUsers`, `usp_UpdateUser`, `usp_DeleteUser`, `usp_SearchUsers`).
4. **Wallet Management (`frmWallets`)** — Create wallets, check balances, update wallet status (`Active`/`Suspended`), delete unused wallets, and perform **Cash-In (Add Money)** & **Cash-Out (Withdraw Money)** via active franchise agents (`usp_CashIn`, `usp_CashOut`).
5. **Transaction Screen (`frmTransactions`)** — Perform atomic **Send Money**, **Receive Money**, and **Transfer to Bank** operations (`usp_WalletTransfer`, `usp_BankTransfer`) and search full transaction history.
6. **Bill Payment & Top-up Screen (`frmBillPayments`)** — Pay **Utility Bills** (Electricity, Gas, Water, Internet) and **Mobile Load / Top-ups** (`usp_PayBill`) and search payment history.
7. **Reports Screen (`frmReports`)** — View and filter **Transaction Reports**, **User Activity Logs**, and **Wallet Balances & Tiers** directly from SQL Views (`vw_TransactionReports`, `vw_UserActivityReports`, `vw_WalletBalanceReports`).

---

## 2. Repository Structure

```text
24-Arid-0216_DigitalWalletSystem_GUI/
├── Database/
│   ├── 24-Arid-0216_DigitalWalletSystem_Complete.sql     # All-in-one Master SQL script (DB + Tables + Data + Views + Triggers + Functions + Procedures)
│   ├── 24-Arid-0216, Digital Wallet System.sql           # Task 1: Database, 8 Tables, Constraints, 20+ Records, Views & Triggers
│   ├── 24-Arid-0216_DigitalWalletSystem_Procedures.sql   # Task 2: 27 Stored Procedures + Validation & Test Queries
│   └── 24-Arid-0216_DigitalWalletSystem_Functions.sql    # Task 2: 10 Functions (4 Scalar, 3 Inline TVF, 3 Multi-Statement TVF) + Test Queries
├── DigitalWalletSystem/
│   ├── Program.cs
│   ├── DbHelper.cs                                       # Centralized SQL Server connection & Stored Procedure helper
│   ├── frmLogin.cs / frmLogin.Designer.cs
│   ├── frmDashboard.cs / frmDashboard.Designer.cs
│   ├── frmUsers.cs / frmUsers.Designer.cs
│   ├── frmWallets.cs / frmWallets.Designer.cs
│   ├── frmTransactions.cs / frmTransactions.Designer.cs
│   ├── frmBillPayments.cs / frmBillPayments.Designer.cs
│   └── frmReports.cs / frmReports.Designer.cs
├── DigitalWalletSystem.sln
├── README_SETUP.txt
└── README.md
```

---

## 3. Database Objects Summary (`DigitalWalletDB`)
- **8 Relational Tables (20+ records each):** `Users`, `Wallet`, `Bank_Account`, `Agent`, `Biller`, `Transactions`, `Bill_Payment`, `User_Activity_Log`
- **Constraints:** `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`
- **3 SQL Views:** `vw_TransactionReports`, `vw_UserActivityReports`, `vw_WalletBalanceReports`
- **2 SQL Triggers:** `trg_AuditUserChanges` (automatic registration/profile/PIN audit log), `trg_ProtectAdminAccount` (prevents deleting the primary/last active Admin)
- **10 SQL Functions:** 4 Scalar-Valued, 3 Inline Table-Valued, 3 Multi-Statement Table-Valued
- **27 Stored Procedures:** Full CRUD, Search, Atomic `TRY...CATCH` Financial Operations, and Reporting

---

## 4. How to Run
1. Open **SQL Server Management Studio (SSMS)** and connect to your SQL Server instance (`localhost`).
2. Open and execute **`Database/24-Arid-0216_DigitalWalletSystem_Complete.sql`** (**F5**) to create `DigitalWalletDB` and all tables, seed records, views, triggers, functions, and stored procedures in one step.
3. Open **`DigitalWalletSystem.sln`** in **Visual Studio** (if using SQL Express, update `Server=localhost` in `DigitalWalletSystem/DbHelper.cs` to `Server=.\SQLEXPRESS`).
4. Press **F5** to launch the application.
   - **Default Admin Mobile:** `03111000111`
   - **Default Admin PIN:** `8919`
