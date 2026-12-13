using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmTransactions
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
            grpDetails = new GroupBox();
            lblTxType = new Label();
            cmbTxType = new ComboBox();
            lblFromWallet = new Label();
            cmbFromWallet = new ComboBox();
            lblTarget = new Label();
            cmbTarget = new ComboBox();
            lblAmount = new Label();
            txtAmount = new TextBox();
            lblDescription = new Label();
            txtDescription = new TextBox();
            btnSubmit = new Button();
            btnClear = new Button();
            lblSearch = new Label();
            txtSearch = new TextBox();
            btnSearch = new Button();
            btnShowAll = new Button();
            dgvTransactions = new DataGridView();
            panelHeader.SuspendLayout();
            grpDetails.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dgvTransactions).BeginInit();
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
            panelHeader.Size = new Size(1150, 60);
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
            lblTitle.Text = "Transactions (Send Money / Receive Money / Bank Transfer)";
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
            btnClose.Location = new Point(1035, 13);
            btnClose.Name = "btnClose";
            btnClose.Size = new Size(100, 34);
            btnClose.TabIndex = 1;
            btnClose.Text = "Back";
            btnClose.UseVisualStyleBackColor = false;
            btnClose.Click += btnClose_Click;
            //
            // grpDetails
            //
            grpDetails.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            grpDetails.ForeColor = Color.FromArgb(31, 78, 121);
            grpDetails.Controls.Add(lblTxType);
            grpDetails.Controls.Add(cmbTxType);
            grpDetails.Controls.Add(lblFromWallet);
            grpDetails.Controls.Add(cmbFromWallet);
            grpDetails.Controls.Add(lblTarget);
            grpDetails.Controls.Add(cmbTarget);
            grpDetails.Controls.Add(lblAmount);
            grpDetails.Controls.Add(txtAmount);
            grpDetails.Controls.Add(lblDescription);
            grpDetails.Controls.Add(txtDescription);
            grpDetails.Controls.Add(btnSubmit);
            grpDetails.Controls.Add(btnClear);
            grpDetails.Location = new Point(15, 75);
            grpDetails.Name = "grpDetails";
            grpDetails.Size = new Size(340, 480);
            grpDetails.TabIndex = 1;
            grpDetails.TabStop = false;
            grpDetails.Text = "Perform Transaction";
            //
            // lblTxType
            //
            lblTxType.AutoSize = true;
            lblTxType.Font = new Font("Segoe UI", 9.5F);
            lblTxType.ForeColor = Color.Black;
            lblTxType.Location = new Point(15, 32);
            lblTxType.Name = "lblTxType";
            lblTxType.TabIndex = 0;
            lblTxType.Text = "Transaction Operation";
            //
            // cmbTxType
            //
            cmbTxType.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbTxType.Font = new Font("Segoe UI", 10F);
            cmbTxType.Items.AddRange(new object[] { "Send Money", "Receive Money", "Transfer to Bank" });
            cmbTxType.Location = new Point(15, 54);
            cmbTxType.Name = "cmbTxType";
            cmbTxType.Size = new Size(310, 25);
            cmbTxType.TabIndex = 1;
            cmbTxType.SelectedIndexChanged += cmbTxType_SelectedIndexChanged;
            //
            // lblFromWallet
            //
            lblFromWallet.AutoSize = true;
            lblFromWallet.Font = new Font("Segoe UI", 9.5F);
            lblFromWallet.ForeColor = Color.Black;
            lblFromWallet.Location = new Point(15, 92);
            lblFromWallet.Name = "lblFromWallet";
            lblFromWallet.TabIndex = 2;
            lblFromWallet.Text = "Sender Wallet";
            //
            // cmbFromWallet
            //
            cmbFromWallet.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbFromWallet.Font = new Font("Segoe UI", 9.5F);
            cmbFromWallet.Location = new Point(15, 114);
            cmbFromWallet.Name = "cmbFromWallet";
            cmbFromWallet.Size = new Size(310, 25);
            cmbFromWallet.TabIndex = 3;
            //
            // lblTarget
            //
            lblTarget.AutoSize = true;
            lblTarget.Font = new Font("Segoe UI", 9.5F);
            lblTarget.ForeColor = Color.Black;
            lblTarget.Location = new Point(15, 152);
            lblTarget.Name = "lblTarget";
            lblTarget.TabIndex = 4;
            lblTarget.Text = "Receiver Wallet";
            //
            // cmbTarget
            //
            cmbTarget.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbTarget.Font = new Font("Segoe UI", 9.5F);
            cmbTarget.Location = new Point(15, 174);
            cmbTarget.Name = "cmbTarget";
            cmbTarget.Size = new Size(310, 25);
            cmbTarget.TabIndex = 5;
            //
            // lblAmount
            //
            lblAmount.AutoSize = true;
            lblAmount.Font = new Font("Segoe UI", 9.5F);
            lblAmount.ForeColor = Color.Black;
            lblAmount.Location = new Point(15, 212);
            lblAmount.Name = "lblAmount";
            lblAmount.TabIndex = 6;
            lblAmount.Text = "Amount (Rs)";
            //
            // txtAmount
            //
            txtAmount.Font = new Font("Segoe UI", 10F);
            txtAmount.Location = new Point(15, 234);
            txtAmount.MaxLength = 12;
            txtAmount.Name = "txtAmount";
            txtAmount.Size = new Size(310, 25);
            txtAmount.TabIndex = 7;
            //
            // lblDescription
            //
            lblDescription.AutoSize = true;
            lblDescription.Font = new Font("Segoe UI", 9.5F);
            lblDescription.ForeColor = Color.Black;
            lblDescription.Location = new Point(15, 272);
            lblDescription.Name = "lblDescription";
            lblDescription.TabIndex = 8;
            lblDescription.Text = "Description / Reference Note";
            //
            // txtDescription
            //
            txtDescription.Font = new Font("Segoe UI", 10F);
            txtDescription.Location = new Point(15, 294);
            txtDescription.MaxLength = 200;
            txtDescription.Name = "txtDescription";
            txtDescription.Size = new Size(310, 25);
            txtDescription.TabIndex = 9;
            //
            // btnSubmit
            //
            btnSubmit.BackColor = Color.FromArgb(39, 174, 96);
            btnSubmit.Cursor = Cursors.Hand;
            btnSubmit.FlatAppearance.BorderSize = 0;
            btnSubmit.FlatStyle = FlatStyle.Flat;
            btnSubmit.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnSubmit.ForeColor = Color.White;
            btnSubmit.Location = new Point(15, 344);
            btnSubmit.Name = "btnSubmit";
            btnSubmit.Size = new Size(310, 42);
            btnSubmit.TabIndex = 10;
            btnSubmit.Text = "Complete Transaction";
            btnSubmit.UseVisualStyleBackColor = false;
            btnSubmit.Click += btnSubmit_Click;
            //
            // btnClear
            //
            btnClear.BackColor = Color.FromArgb(127, 140, 141);
            btnClear.Cursor = Cursors.Hand;
            btnClear.FlatAppearance.BorderSize = 0;
            btnClear.FlatStyle = FlatStyle.Flat;
            btnClear.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnClear.ForeColor = Color.White;
            btnClear.Location = new Point(15, 398);
            btnClear.Name = "btnClear";
            btnClear.Size = new Size(310, 36);
            btnClear.TabIndex = 11;
            btnClear.Text = "Clear";
            btnClear.UseVisualStyleBackColor = false;
            btnClear.Click += btnClear_Click;
            //
            // lblSearch
            //
            lblSearch.AutoSize = true;
            lblSearch.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            lblSearch.ForeColor = Color.FromArgb(31, 78, 121);
            lblSearch.Location = new Point(370, 88);
            lblSearch.Name = "lblSearch";
            lblSearch.TabIndex = 2;
            lblSearch.Text = "Search:";
            //
            // txtSearch
            //
            txtSearch.Font = new Font("Segoe UI", 10F);
            txtSearch.Location = new Point(435, 84);
            txtSearch.Name = "txtSearch";
            txtSearch.Size = new Size(320, 25);
            txtSearch.TabIndex = 3;
            txtSearch.KeyDown += txtSearch_KeyDown;
            //
            // btnSearch
            //
            btnSearch.BackColor = Color.FromArgb(31, 78, 121);
            btnSearch.Cursor = Cursors.Hand;
            btnSearch.FlatAppearance.BorderSize = 0;
            btnSearch.FlatStyle = FlatStyle.Flat;
            btnSearch.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnSearch.ForeColor = Color.White;
            btnSearch.Location = new Point(770, 81);
            btnSearch.Name = "btnSearch";
            btnSearch.Size = new Size(95, 32);
            btnSearch.TabIndex = 4;
            btnSearch.Text = "Search";
            btnSearch.UseVisualStyleBackColor = false;
            btnSearch.Click += btnSearch_Click;
            //
            // btnShowAll
            //
            btnShowAll.BackColor = Color.FromArgb(127, 140, 141);
            btnShowAll.Cursor = Cursors.Hand;
            btnShowAll.FlatAppearance.BorderSize = 0;
            btnShowAll.FlatStyle = FlatStyle.Flat;
            btnShowAll.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnShowAll.ForeColor = Color.White;
            btnShowAll.Location = new Point(875, 81);
            btnShowAll.Name = "btnShowAll";
            btnShowAll.Size = new Size(110, 32);
            btnShowAll.TabIndex = 5;
            btnShowAll.Text = "Show All";
            btnShowAll.UseVisualStyleBackColor = false;
            btnShowAll.Click += btnShowAll_Click;
            //
            // dgvTransactions
            //
            headerStyle.Alignment = DataGridViewContentAlignment.MiddleLeft;
            headerStyle.BackColor = Color.FromArgb(31, 78, 121);
            headerStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            headerStyle.ForeColor = Color.White;
            dgvTransactions.AllowUserToAddRows = false;
            dgvTransactions.AllowUserToDeleteRows = false;
            dgvTransactions.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgvTransactions.BackgroundColor = Color.White;
            dgvTransactions.ColumnHeadersDefaultCellStyle = headerStyle;
            dgvTransactions.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dgvTransactions.EnableHeadersVisualStyles = false;
            dgvTransactions.Location = new Point(370, 125);
            dgvTransactions.MultiSelect = false;
            dgvTransactions.Name = "dgvTransactions";
            dgvTransactions.ReadOnly = true;
            dgvTransactions.RowHeadersVisible = false;
            dgvTransactions.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgvTransactions.Size = new Size(765, 430);
            dgvTransactions.TabIndex = 6;
            //
            // frmTransactions
            //
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackColor = Color.FromArgb(244, 246, 249);
            ClientSize = new Size(1150, 575);
            Controls.Add(panelHeader);
            Controls.Add(grpDetails);
            Controls.Add(lblSearch);
            Controls.Add(txtSearch);
            Controls.Add(btnSearch);
            Controls.Add(btnShowAll);
            Controls.Add(dgvTransactions);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmTransactions";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Transactions - Digital Wallet System";
            Load += frmTransactions_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            grpDetails.ResumeLayout(false);
            grpDetails.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dgvTransactions).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Button btnClose;
        private GroupBox grpDetails;
        private Label lblTxType;
        private ComboBox cmbTxType;
        private Label lblFromWallet;
        private ComboBox cmbFromWallet;
        private Label lblTarget;
        private ComboBox cmbTarget;
        private Label lblAmount;
        private TextBox txtAmount;
        private Label lblDescription;
        private TextBox txtDescription;
        private Button btnSubmit;
        private Button btnClear;
        private Label lblSearch;
        private TextBox txtSearch;
        private Button btnSearch;
        private Button btnShowAll;
        private DataGridView dgvTransactions;
    }
}
