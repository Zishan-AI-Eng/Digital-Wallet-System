<div align="center">

<img src="./assets/hero-banner.svg" alt="Digital Wallet System Banner" width="100%" />

<br/>

[![.NET 10](https://img.shields.io/badge/.NET%2010-Windows%20Forms-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)](#)
[![C#](https://img.shields.io/badge/C%23-Desktop%20GUI-239120?style=for-the-badge&logo=csharp&logoColor=white)](#)
[![SQL Server](https://img.shields.io/badge/Microsoft%20SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](#)
[![ACID](https://img.shields.io/badge/Transactions-ACID%20Protected-27AE60?style=for-the-badge)](#)

**An EasyPaisa-inspired desktop wallet platform for user onboarding, agent Cash-In/Cash-Out, P2P & bank transfers, utility bill payments, and real-time SQL analytics.**

</div>

---

## Live System Walkthrough

<div align="center">
  <img src="./assets/demo-walkthrough.gif" alt="Digital Wallet System Walkthrough" width="96%" />
</div>

---

## System Architecture

<div align="center">
  <img src="./assets/architecture-flow.svg" alt="2-Tier System Architecture" width="100%" />
</div>

---

## Interface Gallery

<table>
  <tr>
    <td width="50%" align="center">
      <img src="./assets/screenshots/01-login.png" alt="Admin Login" width="100%" />
      <br/>
      <b>01 · Admin Authentication</b><br/>
      <sub>PIN verification &amp; automated login/failed-attempt audit trail</sub>
    </td>
    <td width="50%" align="center">
      <img src="./assets/screenshots/02-dashboard.png" alt="KPI Dashboard" width="100%" />
      <br/>
      <b>02 · Real-Time KPI Dashboard</b><br/>
      <sub>Live wallet liquidity, transaction counters &amp; 1-click module hub</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="./assets/screenshots/03-wallets.png" alt="Wallet Management" width="100%" />
      <br/>
      <b>03 · Wallet &amp; Agent Cash-In / Cash-Out</b><br/>
      <sub>Create wallets, toggle status &amp; deposit/withdraw via franchise agents</sub>
    </td>
    <td width="50%" align="center">
      <img src="./assets/screenshots/04-transactions.png" alt="Transactions" width="100%" />
      <br/>
      <b>04 · P2P &amp; Bank Transfers</b><br/>
      <sub>Atomic wallet-to-wallet Send/Receive &amp; IBFT bank transfers</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="./assets/screenshots/05-bill-payments.png" alt="Bill Payments" width="100%" />
      <br/>
      <b>05 · Utility Bills &amp; Mobile Top-ups</b><br/>
      <sub>Electricity, gas, water, internet bills &amp; telecom mobile loads</sub>
    </td>
    <td width="50%" align="center">
      <img src="./assets/screenshots/06-reports.png" alt="System Reports" width="100%" />
      <br/>
      <b>06 · Live SQL View Reports</b><br/>
      <sub>Instant ledger analytics, user activity logs &amp; wallet tier breakdown</sub>
    </td>
  </tr>
</table>

---

## Database Engine (`DigitalWalletDB`)

| Layer | Count | Highlights |
| :--- | :---: | :--- |
| **Relational Tables** | `8` | `Users`, `Wallet`, `Bank_Account`, `Agent`, `Biller`, `Transactions`, `Bill_Payment`, `User_Activity_Log` *(20+ rows each)* |
| **Stored Procedures** | `27` | Parameterized CRUD, instant search &amp; `TRY...CATCH` atomic financial transfers |
| **User-Defined Functions** | `10` | `4` Scalar-Valued · `3` Inline Table-Valued · `3` Multi-Statement Table-Valued |
| **SQL Views** | `3` | `vw_TransactionReports` · `vw_UserActivityReports` · `vw_WalletBalanceReports` |
| **SQL Triggers** | `2` | `trg_AuditUserChanges` *(auto audit log)* · `trg_ProtectAdminAccount` *(admin guard)* |

<details>
<summary><b>📂 Click to view Repository File Tree</b></summary>

```text
├── assets/                                               # Animated SVG banners, walkthrough GIF & screenshots
├── Database/
│   ├── 24-Arid-0216_DigitalWalletSystem_Complete.sql     # ★ All-in-One Master Script (Run this in SSMS)
│   ├── 24-Arid-0216, Digital Wallet System.sql           # Schema, Constraints, 20+ Seed Data, Views & Triggers
│   ├── 24-Arid-0216_DigitalWalletSystem_Procedures.sql   # 27 Stored Procedures + Validation Tests
│   └── 24-Arid-0216_DigitalWalletSystem_Functions.sql    # 10 Functions (Scalar, Inline TVF, Multi-Statement TVF)
├── DigitalWalletSystem/                                  # C# WinForms Application (.NET 10)
│   ├── DbHelper.cs                                       # Centralized SQL Server & Stored Procedure Gateway
│   ├── frmLogin.cs        │ frmDashboard.cs              # Auth & Live Summary Hub
│   ├── frmUsers.cs        │ frmWallets.cs                # User CRUD & Wallet Cash-In / Cash-Out
│   ├── frmTransactions.cs │ frmBillPayments.cs           # Money Transfers, Bills & Mobile Top-ups
│   └── frmReports.cs                                     # SQL View Analytics & Filtering
└── DigitalWalletSystem.sln
```

</details>

---

## Quick Start (3 Steps)

1. **Database:** Open [`Database/24-Arid-0216_DigitalWalletSystem_Complete.sql`](./Database/24-Arid-0216_DigitalWalletSystem_Complete.sql) in **SSMS** and press **`F5`**.
2. **Server Config *(if using SQL Express)*:** Update `Server=localhost` to `Server=.\SQLEXPRESS` in [`DigitalWalletSystem/DbHelper.cs`](./DigitalWalletSystem/DbHelper.cs).
3. **Run App:** Open [`DigitalWalletSystem.sln`](./DigitalWalletSystem.sln) in **Visual Studio** and press **`F5`**.

> **Default Admin Credentials:** Mobile `03111000111` &nbsp;|&nbsp; PIN `8919`

---

<div align="center">
  <sub>Built for <b>Advance Database Management System (AI-6A, 6th Semester)</b></sub><br/>
  <b>Zeeshan Khan (24-Arid-0216)</b> &nbsp;•&nbsp; <b>Qamar ud Din (24-Arid-0169)</b>
</div>
