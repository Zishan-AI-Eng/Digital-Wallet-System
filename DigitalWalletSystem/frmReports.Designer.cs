using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmReports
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
            DataGridViewCellStyle headerStyle = new DataGridViewCellStyle();
            panelHeader = new Panel();
            lblTitle = new Label();
            btnClose = new Button();
            btnTxReport = new Button();
            btnActivityReport = new Button();
            btnWalletReport = new Button();
            lblSearch = new Label();
            txtSearch = new TextBox();
            btnSearch = new Button();
            btnReset = new Button();
            dgvReport = new DataGridView();
            pnlSummary = new Panel();
            lblSummary = new Label();
            panelHeader.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dgvReport).BeginInit();
            pnlSummary.SuspendLayout();
            SuspendLayout();
            //
            // panelHeader
            //
            panelHeader.BackColor = Color.FromArgb(31, 78, 121);
            panelHeader.Controls.Add(lblTitle);
            panelHeader.Controls.Add(btnClose);
            panelHeader.Dock = DockStyle.Top;
            panelHeader.Location = new Point(0, 0);
            panelHeader.Name = "panelHeader";
            panelHeader.Size = new Size(1120, 60);
            panelHeader.TabIndex = 0;
            //
            // lblTitle
            //
            lblTitle.AutoSize = true;
            lblTitle.Font = new Font("Segoe UI", 15F, FontStyle.Bold);
            lblTitle.ForeColor = Color.White;
            lblTitle.Location = new Point(20, 14);
            lblTitle.Name = "lblTitle";
            lblTitle.TabIndex = 0;
            lblTitle.Text = "System Reports (Transactions / User Activity / Wallet Balances)";
            //
            // btnClose
            //
            btnClose.Anchor = AnchorStyles.Top | AnchorStyles.Right;
            btnClose.BackColor = Color.FromArgb(192, 57, 43);
            btnClose.Cursor = Cursors.Hand;
            btnClose.FlatAppearance.BorderSize = 0;
            btnClose.FlatStyle = FlatStyle.Flat;
            btnClose.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnClose.ForeColor = Color.White;
            btnClose.Location = new Point(1005, 13);
            btnClose.Name = "btnClose";
            btnClose.Size = new Size(100, 34);
            btnClose.TabIndex = 1;
            btnClose.Text = "Back";
            btnClose.UseVisualStyleBackColor = false;
            btnClose.Click += btnClose_Click;
            //
            // btnTxReport
            //
            btnTxReport.BackColor = Color.FromArgb(31, 78, 121);
            btnTxReport.Cursor = Cursors.Hand;
            btnTxReport.FlatAppearance.BorderSize = 0;
            btnTxReport.FlatStyle = FlatStyle.Flat;
            btnTxReport.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnTxReport.ForeColor = Color.White;
            btnTxReport.Location = new Point(20, 76);
            btnTxReport.Name = "btnTxReport";
            btnTxReport.Size = new Size(185, 36);
            btnTxReport.TabIndex = 1;
            btnTxReport.Text = "Transaction Reports";
            btnTxReport.UseVisualStyleBackColor = false;
            btnTxReport.Click += btnTxReport_Click;
            //
            // btnActivityReport
            //
            btnActivityReport.BackColor = Color.FromArgb(127, 140, 141);
            btnActivityReport.Cursor = Cursors.Hand;
            btnActivityReport.FlatAppearance.BorderSize = 0;
            btnActivityReport.FlatStyle = FlatStyle.Flat;
            btnActivityReport.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnActivityReport.ForeColor = Color.White;
            btnActivityReport.Location = new Point(213, 76);
            btnActivityReport.Name = "btnActivityReport";
            btnActivityReport.Size = new Size(170, 36);
            btnActivityReport.TabIndex = 2;
            btnActivityReport.Text = "User Activity";
            btnActivityReport.UseVisualStyleBackColor = false;
            btnActivityReport.Click += btnActivityReport_Click;
            //
            // btnWalletReport
            //
            btnWalletReport.BackColor = Color.FromArgb(127, 140, 141);
            btnWalletReport.Cursor = Cursors.Hand;
            btnWalletReport.FlatAppearance.BorderSize = 0;
            btnWalletReport.FlatStyle = FlatStyle.Flat;
            btnWalletReport.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnWalletReport.ForeColor = Color.White;
            btnWalletReport.Location = new Point(391, 76);
            btnWalletReport.Name = "btnWalletReport";
            btnWalletReport.Size = new Size(175, 36);
            btnWalletReport.TabIndex = 3;
            btnWalletReport.Text = "Wallet Balances";
            btnWalletReport.UseVisualStyleBackColor = false;
            btnWalletReport.Click += btnWalletReport_Click;
            //
            // lblSearch
            //
            lblSearch.AutoSize = true;
            lblSearch.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            lblSearch.ForeColor = Color.FromArgb(31, 78, 121);
            lblSearch.Location = new Point(625, 85);
            lblSearch.Name = "lblSearch";
            lblSearch.TabIndex = 4;
            lblSearch.Text = "Filter:";
            //
            // txtSearch
            //
            txtSearch.Font = new Font("Segoe UI", 10F);
            txtSearch.Location = new Point(675, 81);
            txtSearch.Name = "txtSearch";
            txtSearch.Size = new Size(235, 25);
            txtSearch.TabIndex = 5;
            txtSearch.KeyDown += txtSearch_KeyDown;
            //
            // btnSearch
            //
            btnSearch.BackColor = Color.FromArgb(31, 78, 121);
            btnSearch.Cursor = Cursors.Hand;
            btnSearch.FlatAppearance.BorderSize = 0;
            btnSearch.FlatStyle = FlatStyle.Flat;
            btnSearch.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            btnSearch.ForeColor = Color.White;
            btnSearch.Location = new Point(920, 78);
            btnSearch.Name = "btnSearch";
            btnSearch.Size = new Size(85, 32);
            btnSearch.TabIndex = 6;
            btnSearch.Text = "Filter";
            btnSearch.UseVisualStyleBackColor = false;
            btnSearch.Click += btnSearch_Click;
            //
            // btnReset
            //
            btnReset.BackColor = Color.FromArgb(127, 140, 141);
            btnReset.Cursor = Cursors.Hand;
            btnReset.FlatAppearance.BorderSize = 0;
            btnReset.FlatStyle = FlatStyle.Flat;
            btnReset.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            btnReset.ForeColor = Color.White;
            btnReset.Location = new Point(1015, 78);
            btnReset.Name = "btnReset";
            btnReset.Size = new Size(85, 32);
            btnReset.TabIndex = 7;
            btnReset.Text = "Show All";
            btnReset.UseVisualStyleBackColor = false;
            btnReset.Click += btnReset_Click;
            //
            // dgvReport
            //
            headerStyle.Alignment = DataGridViewContentAlignment.MiddleLeft;
            headerStyle.BackColor = Color.FromArgb(31, 78, 121);
            headerStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            headerStyle.ForeColor = Color.White;
            dgvReport.AllowUserToAddRows = false;
            dgvReport.AllowUserToDeleteRows = false;
            dgvReport.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgvReport.BackgroundColor = Color.White;
            dgvReport.ColumnHeadersDefaultCellStyle = headerStyle;
            dgvReport.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dgvReport.EnableHeadersVisualStyles = false;
            dgvReport.Location = new Point(20, 124);
            dgvReport.MultiSelect = false;
            dgvReport.Name = "dgvReport";
            dgvReport.ReadOnly = true;
            dgvReport.RowHeadersVisible = false;
            dgvReport.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgvReport.Size = new Size(1080, 426);
            dgvReport.TabIndex = 8;
            //
            // pnlSummary
            //
            pnlSummary.BackColor = Color.White;
            pnlSummary.BorderStyle = BorderStyle.FixedSingle;
            pnlSummary.Controls.Add(lblSummary);
            pnlSummary.Location = new Point(20, 560);
            pnlSummary.Name = "pnlSummary";
            pnlSummary.Size = new Size(1080, 40);
            pnlSummary.TabIndex = 9;
            //
            // lblSummary
            //
            lblSummary.AutoSize = true;
            lblSummary.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            lblSummary.ForeColor = Color.FromArgb(31, 78, 121);
            lblSummary.Location = new Point(12, 9);
            lblSummary.Name = "lblSummary";
            lblSummary.TabIndex = 0;
            lblSummary.Text = "Summary";
            //
            // frmReports
            //
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackColor = Color.FromArgb(244, 246, 249);
            ClientSize = new Size(1120, 615);
            Controls.Add(panelHeader);
            Controls.Add(btnTxReport);
            Controls.Add(btnActivityReport);
            Controls.Add(btnWalletReport);
            Controls.Add(lblSearch);
            Controls.Add(txtSearch);
            Controls.Add(btnSearch);
            Controls.Add(btnReset);
            Controls.Add(dgvReport);
            Controls.Add(pnlSummary);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmReports";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Reports - Digital Wallet System";
            Load += frmReports_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dgvReport).EndInit();
            pnlSummary.ResumeLayout(false);
            pnlSummary.PerformLayout();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Button btnClose;
        private Button btnTxReport;
        private Button btnActivityReport;
        private Button btnWalletReport;
        private Label lblSearch;
        private TextBox txtSearch;
        private Button btnSearch;
        private Button btnReset;
        private DataGridView dgvReport;
        private Panel pnlSummary;
        private Label lblSummary;
    }
}
