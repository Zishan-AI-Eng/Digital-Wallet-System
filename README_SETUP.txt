DIGITAL WALLET SYSTEM - RESTORE STEPS
=====================================
Students: Zeeshan Khan (24-Arid-0216), Qamar ud Din (24-Arid-0169)

FOLDER CONTENT
  Database\
    - 24-Arid-0216_DigitalWalletSystem_Complete.sql     (All-in-One Master Script: DB + Tables + Views + Triggers + Functions + Procedures)
    - 24-Arid-0216, Digital Wallet System.sql           (Task 1: 8 Tables + Constraints + 20+ Records + Views + Triggers)
    - 24-Arid-0216_DigitalWalletSystem_Procedures.sql   (Task 2: Stored Procedures + Tests)
    - 24-Arid-0216_DigitalWalletSystem_Functions.sql    (Task 2: 10 Functions + Tests)
  DigitalWalletSystem.sln -> open this file in Visual Studio (Task 3: C# WinForms GUI)

QUICK SETUP:
  STEP 1: Open SSMS and connect to SQL Server (localhost, Windows Authentication).
  STEP 2: Open Database\24-Arid-0216_DigitalWalletSystem_Complete.sql and press F5.
  STEP 3: Open DigitalWalletSystem.sln in Visual Studio and press F5.
          Default Admin Login -> Mobile: 03111000111   PIN: 8919

IF THE APP CANNOT CONNECT: open DigitalWalletSystem\DbHelper.cs and change
"Server=localhost" to your server name (for example .\SQLEXPRESS).
