using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmDashboard
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        private void InitializeComponent()
        {
            panelHeader = new Panel();
            lblTitle = new Label();
            lblWelcome = new Label();
            btnLogout = new Button();
            lblOverview = new Label();
            lblModules = new Label();
            lblFooter = new Label();
            pnlUsers = new Panel();
            lblUsersCaption = new Label();
            lblUsersValue = new Label();
            pnlWallets = new Panel();
            lblWalletsCaption = new Label();
            lblWalletsValue = new Label();
            pnlBalance = new Panel();
            lblBalanceCaption = new Label();
            lblBalanceValue = new Label();
            pnlTransactions = new Panel();
            lblTransactionsCaption = new Label();
            lblTransactionsValue = new Label();
            pnlBills = new Panel();
            lblBillsCaption = new Label();
            lblBillsValue = new Label();
            btnUsers = new Button();
            btnWallets = new Button();
            btnTransactions = new Button();
            btnBillPayments = new Button();
            btnReports = new Button();
            panelHeader.SuspendLayout();
            pnlUsers.SuspendLayout();
            pnlWallets.SuspendLayout();
            pnlBalance.SuspendLayout();
            pnlTransactions.SuspendLayout();
            pnlBills.SuspendLayout();
            SuspendLayout();
            //
            // panelHeader
            //
            panelHeader.BackColor = Color.FromArgb(31, 78, 121);
            panelHeader.Controls.Add(lblTitle);
            panelHeader.Controls.Add(lblWelcome);
            panelHeader.Controls.Add(btnLogout);
            panelHeader.Dock = DockStyle.Top;
            panelHeader.Location = new Point(0, 0);
            panelHeader.Name = "panelHeader";
            panelHeader.Size = new Size(1000, 70);
            panelHeader.TabIndex = 0;
            //
            // lblTitle
            //
            lblTitle.AutoSize = true;
            lblTitle.Font = new Font("Segoe UI", 16F, FontStyle.Bold);
            lblTitle.ForeColor = Color.White;
            lblTitle.Location = new Point(20, 18);
            lblTitle.Name = "lblTitle";
            lblTitle.TabIndex = 0;
            lblTitle.Text = "Digital Wallet System - Dashboard";
            //
            // lblWelcome
            //
            lblWelcome.Anchor = AnchorStyles.Top | AnchorStyles.Right;
            lblWelcome.Font = new Font("Segoe UI", 10F);
            lblWelcome.ForeColor = Color.FromArgb(255, 192, 0);
            lblWelcome.Location = new Point(540, 24);
            lblWelcome.Name = "lblWelcome";
            lblWelcome.Size = new Size(330, 24);
            lblWelcome.TabIndex = 1;
            lblWelcome.Text = "Welcome";
            lblWelcome.TextAlign = ContentAlignment.MiddleRight;
            //
            // btnLogout
            //
            btnLogout.Anchor = AnchorStyles.Top | AnchorStyles.Right;
            btnLogout.BackColor = Color.FromArgb(192, 57, 43);
            btnLogout.Cursor = Cursors.Hand;
            btnLogout.FlatAppearance.BorderSize = 0;
            btnLogout.FlatStyle = FlatStyle.Flat;
            btnLogout.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnLogout.ForeColor = Color.White;
            btnLogout.Location = new Point(880, 18);
            btnLogout.Name = "btnLogout";
            btnLogout.Size = new Size(100, 34);
            btnLogout.TabIndex = 2;
            btnLogout.Text = "Logout";
            btnLogout.UseVisualStyleBackColor = false;
            btnLogout.Click += btnLogout_Click;
            //
            // lblOverview
            //
            lblOverview.AutoSize = true;
            lblOverview.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            lblOverview.ForeColor = Color.FromArgb(31, 78, 121);
            lblOverview.Location = new Point(20, 85);
            lblOverview.Name = "lblOverview";
            lblOverview.TabIndex = 1;
            lblOverview.Text = "System Overview";
            //
            // pnlUsers
            //
            pnlUsers.BackColor = Color.White;
            pnlUsers.BorderStyle = BorderStyle.FixedSingle;
            pnlUsers.Controls.Add(lblUsersCaption);
            pnlUsers.Controls.Add(lblUsersValue);
            pnlUsers.Location = new Point(20, 115);
            pnlUsers.Name = "pnlUsers";
            pnlUsers.Size = new Size(178, 82);
            pnlUsers.TabIndex = 2;
            //
            // lblUsersCaption
            //
            lblUsersCaption.AutoSize = true;
            lblUsersCaption.Font = new Font("Segoe UI", 9F);
            lblUsersCaption.ForeColor = Color.Gray;
            lblUsersCaption.Location = new Point(12, 10);
            lblUsersCaption.Name = "lblUsersCaption";
            lblUsersCaption.TabIndex = 0;
            lblUsersCaption.Text = "Total Users";
            //
            // lblUsersValue
            //
            lblUsersValue.AutoSize = true;
            lblUsersValue.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblUsersValue.ForeColor = Color.FromArgb(31, 78, 121);
            lblUsersValue.Location = new Point(12, 36);
            lblUsersValue.Name = "lblUsersValue";
            lblUsersValue.TabIndex = 1;
            lblUsersValue.Text = "0";
            //
            // pnlWallets
            //
            pnlWallets.BackColor = Color.White;
            pnlWallets.BorderStyle = BorderStyle.FixedSingle;
            pnlWallets.Controls.Add(lblWalletsCaption);
            pnlWallets.Controls.Add(lblWalletsValue);
            pnlWallets.Location = new Point(210, 115);
            pnlWallets.Name = "pnlWallets";
            pnlWallets.Size = new Size(178, 82);
            pnlWallets.TabIndex = 3;
            //
            // lblWalletsCaption
            //
            lblWalletsCaption.AutoSize = true;
            lblWalletsCaption.Font = new Font("Segoe UI", 9F);
            lblWalletsCaption.ForeColor = Color.Gray;
            lblWalletsCaption.Location = new Point(12, 10);
            lblWalletsCaption.Name = "lblWalletsCaption";
            lblWalletsCaption.TabIndex = 0;
            lblWalletsCaption.Text = "Total Wallets";
            //
            // lblWalletsValue
            //
            lblWalletsValue.AutoSize = true;
            lblWalletsValue.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblWalletsValue.ForeColor = Color.FromArgb(31, 78, 121);
            lblWalletsValue.Location = new Point(12, 36);
            lblWalletsValue.Name = "lblWalletsValue";
            lblWalletsValue.TabIndex = 1;
            lblWalletsValue.Text = "0";
            //
            // pnlBalance
            //
            pnlBalance.BackColor = Color.White;
            pnlBalance.BorderStyle = BorderStyle.FixedSingle;
            pnlBalance.Controls.Add(lblBalanceCaption);
            pnlBalance.Controls.Add(lblBalanceValue);
            pnlBalance.Location = new Point(400, 115);
            pnlBalance.Name = "pnlBalance";
            pnlBalance.Size = new Size(200, 82);
            pnlBalance.TabIndex = 4;
            //
            // lblBalanceCaption
            //
            lblBalanceCaption.AutoSize = true;
            lblBalanceCaption.Font = new Font("Segoe UI", 9F);
            lblBalanceCaption.ForeColor = Color.Gray;
            lblBalanceCaption.Location = new Point(12, 10);
            lblBalanceCaption.Name = "lblBalanceCaption";
            lblBalanceCaption.TabIndex = 0;
            lblBalanceCaption.Text = "Total Wallet Balance";
            //
            // lblBalanceValue
            //
            lblBalanceValue.AutoSize = true;
            lblBalanceValue.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblBalanceValue.ForeColor = Color.FromArgb(31, 78, 121);
            lblBalanceValue.Location = new Point(12, 36);
            lblBalanceValue.Name = "lblBalanceValue";
            lblBalanceValue.TabIndex = 1;
            lblBalanceValue.Text = "Rs 0";
            //
            // pnlTransactions
            //
            pnlTransactions.BackColor = Color.White;
            pnlTransactions.BorderStyle = BorderStyle.FixedSingle;
            pnlTransactions.Controls.Add(lblTransactionsCaption);
            pnlTransactions.Controls.Add(lblTransactionsValue);
            pnlTransactions.Location = new Point(612, 115);
            pnlTransactions.Name = "pnlTransactions";
            pnlTransactions.Size = new Size(178, 82);
            pnlTransactions.TabIndex = 5;
            //
            // lblTransactionsCaption
            //
            lblTransactionsCaption.AutoSize = true;
            lblTransactionsCaption.Font = new Font("Segoe UI", 9F);
            lblTransactionsCaption.ForeColor = Color.Gray;
            lblTransactionsCaption.Location = new Point(12, 10);
            lblTransactionsCaption.Name = "lblTransactionsCaption";
            lblTransactionsCaption.TabIndex = 0;
            lblTransactionsCaption.Text = "Transactions";
            //
            // lblTransactionsValue
            //
            lblTransactionsValue.AutoSize = true;
            lblTransactionsValue.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblTransactionsValue.ForeColor = Color.FromArgb(31, 78, 121);
            lblTransactionsValue.Location = new Point(12, 36);
            lblTransactionsValue.Name = "lblTransactionsValue";
            lblTransactionsValue.TabIndex = 1;
            lblTransactionsValue.Text = "0";
            //
            // pnlBills
            //
            pnlBills.BackColor = Color.White;
            pnlBills.BorderStyle = BorderStyle.FixedSingle;
            pnlBills.Controls.Add(lblBillsCaption);
            pnlBills.Controls.Add(lblBillsValue);
            pnlBills.Location = new Point(802, 115);
            pnlBills.Name = "pnlBills";
            pnlBills.Size = new Size(178, 82);
            pnlBills.TabIndex = 6;
            //
            // lblBillsCaption
            //
            lblBillsCaption.AutoSize = true;
            lblBillsCaption.Font = new Font("Segoe UI", 9F);
            lblBillsCaption.ForeColor = Color.Gray;
            lblBillsCaption.Location = new Point(12, 10);
            lblBillsCaption.Name = "lblBillsCaption";
            lblBillsCaption.TabIndex = 0;
            lblBillsCaption.Text = "Bill Payments & Top-ups";
            //
            // lblBillsValue
            //
            lblBillsValue.AutoSize = true;
            lblBillsValue.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblBillsValue.ForeColor = Color.FromArgb(31, 78, 121);
            lblBillsValue.Location = new Point(12, 36);
            lblBillsValue.Name = "lblBillsValue";
            lblBillsValue.TabIndex = 1;
            lblBillsValue.Text = "0";
            //
            // lblModules
            //
            lblModules.AutoSize = true;
            lblModules.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            lblModules.ForeColor = Color.FromArgb(31, 78, 121);
            lblModules.Location = new Point(20, 215);
            lblModules.Name = "lblModules";
            lblModules.TabIndex = 7;
            lblModules.Text = "Core Wallet Modules";
            //
            // btnUsers
            //
            btnUsers.BackColor = Color.FromArgb(31, 78, 121);
            btnUsers.Cursor = Cursors.Hand;
            btnUsers.FlatAppearance.BorderSize = 0;
            btnUsers.FlatStyle = FlatStyle.Flat;
            btnUsers.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            btnUsers.ForeColor = Color.White;
            btnUsers.Location = new Point(20, 246);
            btnUsers.Name = "btnUsers";
            btnUsers.Size = new Size(304, 90);
            btnUsers.TabIndex = 8;
            btnUsers.Text = "User Management";
            btnUsers.UseVisualStyleBackColor = false;
            btnUsers.Click += btnUsers_Click;
            //
            // btnWallets
            //
            btnWallets.BackColor = Color.FromArgb(31, 78, 121);
            btnWallets.Cursor = Cursors.Hand;
            btnWallets.FlatAppearance.BorderSize = 0;
            btnWallets.FlatStyle = FlatStyle.Flat;
            btnWallets.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            btnWallets.ForeColor = Color.White;
            btnWallets.Location = new Point(348, 246);
            btnWallets.Name = "btnWallets";
            btnWallets.Size = new Size(304, 90);
            btnWallets.TabIndex = 9;
            btnWallets.Text = "Wallet Management\r\n(Cash-In / Cash-Out)";
            btnWallets.UseVisualStyleBackColor = false;
            btnWallets.Click += btnWallets_Click;
            //
            // btnTransactions
            //
            btnTransactions.BackColor = Color.FromArgb(31, 78, 121);
            btnTransactions.Cursor = Cursors.Hand;
            btnTransactions.FlatAppearance.BorderSize = 0;
            btnTransactions.FlatStyle = FlatStyle.Flat;
            btnTransactions.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            btnTransactions.ForeColor = Color.White;
            btnTransactions.Location = new Point(676, 246);
            btnTransactions.Name = "btnTransactions";
            btnTransactions.Size = new Size(304, 90);
            btnTransactions.TabIndex = 10;
            btnTransactions.Text = "Transactions\r\n(Send / Receive / Bank)";
            btnTransactions.UseVisualStyleBackColor = false;
            btnTransactions.Click += btnTransactions_Click;
            //
            // btnBillPayments
            //
            btnBillPayments.BackColor = Color.FromArgb(31, 78, 121);
            btnBillPayments.Cursor = Cursors.Hand;
            btnBillPayments.FlatAppearance.BorderSize = 0;
            btnBillPayments.FlatStyle = FlatStyle.Flat;
            btnBillPayments.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            btnBillPayments.ForeColor = Color.White;
            btnBillPayments.Location = new Point(184, 352);
            btnBillPayments.Name = "btnBillPayments";
            btnBillPayments.Size = new Size(304, 90);
            btnBillPayments.TabIndex = 11;
            btnBillPayments.Text = "Bill Payment & Top-up";
            btnBillPayments.UseVisualStyleBackColor = false;
            btnBillPayments.Click += btnBillPayments_Click;
            //
            // btnReports
            //
            btnReports.BackColor = Color.FromArgb(39, 174, 96);
            btnReports.Cursor = Cursors.Hand;
            btnReports.FlatAppearance.BorderSize = 0;
            btnReports.FlatStyle = FlatStyle.Flat;
            btnReports.Font = new Font("Segoe UI", 12F, FontStyle.Bold);
            btnReports.ForeColor = Color.White;
            btnReports.Location = new Point(512, 352);
            btnReports.Name = "btnReports";
            btnReports.Size = new Size(304, 90);
            btnReports.TabIndex = 12;
            btnReports.Text = "System Reports\r\n(Transactions / Activity / Balances)";
            btnReports.UseVisualStyleBackColor = false;
            btnReports.Click += btnReports_Click;
            //
            // lblFooter
            //
            lblFooter.Dock = DockStyle.Bottom;
            lblFooter.ForeColor = Color.Gray;
            lblFooter.Location = new Point(0, 465);
            lblFooter.Name = "lblFooter";
            lblFooter.Size = new Size(1000, 35);
            lblFooter.TabIndex = 13;
            lblFooter.Text = "Zeeshan Khan (24-Arid-0216)  |  Qamar ud Din (24-Arid-0169)  |  AI-6A  |  Advance Database Management System";
            lblFooter.TextAlign = ContentAlignment.MiddleCenter;
            //
            // frmDashboard
            //
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackColor = Color.FromArgb(244, 246, 249);
            ClientSize = new Size(1000, 500);
            Controls.Add(panelHeader);
            Controls.Add(lblOverview);
            Controls.Add(pnlUsers);
            Controls.Add(pnlWallets);
            Controls.Add(pnlBalance);
            Controls.Add(pnlTransactions);
            Controls.Add(pnlBills);
            Controls.Add(lblModules);
            Controls.Add(btnUsers);
            Controls.Add(btnWallets);
            Controls.Add(btnTransactions);
            Controls.Add(btnBillPayments);
            Controls.Add(btnReports);
            Controls.Add(lblFooter);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmDashboard";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Dashboard - Digital Wallet System";
            FormClosing += frmDashboard_FormClosing;
            Load += frmDashboard_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            pnlUsers.ResumeLayout(false);
            pnlUsers.PerformLayout();
            pnlWallets.ResumeLayout(false);
            pnlWallets.PerformLayout();
            pnlBalance.ResumeLayout(false);
            pnlBalance.PerformLayout();
            pnlTransactions.ResumeLayout(false);
            pnlTransactions.PerformLayout();
            pnlBills.ResumeLayout(false);
            pnlBills.PerformLayout();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Label lblWelcome;
        private Button btnLogout;
        private Label lblOverview;
        private Label lblModules;
        private Label lblFooter;
        private Panel pnlUsers;
        private Label lblUsersCaption;
        private Label lblUsersValue;
        private Panel pnlWallets;
        private Label lblWalletsCaption;
        private Label lblWalletsValue;
        private Panel pnlBalance;
        private Label lblBalanceCaption;
        private Label lblBalanceValue;
        private Panel pnlTransactions;
        private Label lblTransactionsCaption;
        private Label lblTransactionsValue;
        private Panel pnlBills;
        private Label lblBillsCaption;
        private Label lblBillsValue;
        private Button btnUsers;
        private Button btnWallets;
        private Button btnTransactions;
        private Button btnBillPayments;
        private Button btnReports;
    }
}
