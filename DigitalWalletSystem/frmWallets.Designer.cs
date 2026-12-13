using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmWallets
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
            lblWalletID = new Label();
            txtWalletID = new TextBox();
            lblUser = new Label();
            cmbUser = new ComboBox();
            lblBalance = new Label();
            txtBalance = new TextBox();
            lblStatus = new Label();
            cmbStatus = new ComboBox();
            btnAdd = new Button();
            btnUpdate = new Button();
            btnDelete = new Button();
            btnClear = new Button();
            grpCash = new GroupBox();
            lblAgent = new Label();
            cmbAgent = new ComboBox();
            lblCashAmount = new Label();
            txtCashAmount = new TextBox();
            btnCashIn = new Button();
            btnCashOut = new Button();
            lblSearch = new Label();
            txtSearch = new TextBox();
            btnSearch = new Button();
            btnShowAll = new Button();
            dgvWallets = new DataGridView();
            panelHeader.SuspendLayout();
            grpDetails.SuspendLayout();
            grpCash.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dgvWallets).BeginInit();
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
            lblTitle.Text = "Wallet Management (Cash-In / Cash-Out / Balance)";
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
            // grpDetails
            //
            grpDetails.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            grpDetails.ForeColor = Color.FromArgb(31, 78, 121);
            grpDetails.Controls.Add(lblWalletID);
            grpDetails.Controls.Add(txtWalletID);
            grpDetails.Controls.Add(lblUser);
            grpDetails.Controls.Add(cmbUser);
            grpDetails.Controls.Add(lblBalance);
            grpDetails.Controls.Add(txtBalance);
            grpDetails.Controls.Add(lblStatus);
            grpDetails.Controls.Add(cmbStatus);
            grpDetails.Controls.Add(btnAdd);
            grpDetails.Controls.Add(btnUpdate);
            grpDetails.Controls.Add(btnDelete);
            grpDetails.Controls.Add(btnClear);
            grpDetails.Location = new Point(15, 72);
            grpDetails.Name = "grpDetails";
            grpDetails.Size = new Size(340, 342);
            grpDetails.TabIndex = 1;
            grpDetails.TabStop = false;
            grpDetails.Text = "Wallet Details";
            //
            // lblWalletID
            //
            lblWalletID.AutoSize = true;
            lblWalletID.Font = new Font("Segoe UI", 9.5F);
            lblWalletID.ForeColor = Color.Black;
            lblWalletID.Location = new Point(15, 28);
            lblWalletID.Name = "lblWalletID";
            lblWalletID.TabIndex = 0;
            lblWalletID.Text = "Wallet ID (automatic)";
            //
            // txtWalletID
            //
            txtWalletID.BackColor = Color.FromArgb(235, 235, 235);
            txtWalletID.Font = new Font("Segoe UI", 10F);
            txtWalletID.Location = new Point(15, 49);
            txtWalletID.Name = "txtWalletID";
            txtWalletID.ReadOnly = true;
            txtWalletID.Size = new Size(310, 25);
            txtWalletID.TabIndex = 1;
            txtWalletID.TabStop = false;
            //
            // lblUser
            //
            lblUser.AutoSize = true;
            lblUser.Font = new Font("Segoe UI", 9.5F);
            lblUser.ForeColor = Color.Black;
            lblUser.Location = new Point(15, 79);
            lblUser.Name = "lblUser";
            lblUser.TabIndex = 2;
            lblUser.Text = "Wallet Owner (User)";
            //
            // cmbUser
            //
            cmbUser.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbUser.Font = new Font("Segoe UI", 10F);
            cmbUser.Location = new Point(15, 100);
            cmbUser.Name = "cmbUser";
            cmbUser.Size = new Size(310, 25);
            cmbUser.TabIndex = 3;
            //
            // lblBalance
            //
            lblBalance.AutoSize = true;
            lblBalance.Font = new Font("Segoe UI", 9.5F);
            lblBalance.ForeColor = Color.Black;
            lblBalance.Location = new Point(15, 130);
            lblBalance.Name = "lblBalance";
            lblBalance.TabIndex = 4;
            lblBalance.Text = "Current / Opening Balance (Rs)";
            //
            // txtBalance
            //
            txtBalance.Font = new Font("Segoe UI", 10F);
            txtBalance.Location = new Point(15, 151);
            txtBalance.MaxLength = 12;
            txtBalance.Name = "txtBalance";
            txtBalance.Size = new Size(310, 25);
            txtBalance.TabIndex = 5;
            //
            // lblStatus
            //
            lblStatus.AutoSize = true;
            lblStatus.Font = new Font("Segoe UI", 9.5F);
            lblStatus.ForeColor = Color.Black;
            lblStatus.Location = new Point(15, 181);
            lblStatus.Name = "lblStatus";
            lblStatus.TabIndex = 6;
            lblStatus.Text = "Wallet Status";
            //
            // cmbStatus
            //
            cmbStatus.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbStatus.Font = new Font("Segoe UI", 10F);
            cmbStatus.Items.AddRange(new object[] { "Active", "Suspended" });
            cmbStatus.Location = new Point(15, 202);
            cmbStatus.Name = "cmbStatus";
            cmbStatus.Size = new Size(310, 25);
            cmbStatus.TabIndex = 7;
            //
            // btnAdd
            //
            btnAdd.BackColor = Color.FromArgb(39, 174, 96);
            btnAdd.Cursor = Cursors.Hand;
            btnAdd.FlatAppearance.BorderSize = 0;
            btnAdd.FlatStyle = FlatStyle.Flat;
            btnAdd.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnAdd.ForeColor = Color.White;
            btnAdd.Location = new Point(15, 242);
            btnAdd.Name = "btnAdd";
            btnAdd.Size = new Size(150, 36);
            btnAdd.TabIndex = 8;
            btnAdd.Text = "Create Wallet";
            btnAdd.UseVisualStyleBackColor = false;
            btnAdd.Click += btnAdd_Click;
            //
            // btnUpdate
            //
            btnUpdate.BackColor = Color.FromArgb(31, 78, 121);
            btnUpdate.Cursor = Cursors.Hand;
            btnUpdate.FlatAppearance.BorderSize = 0;
            btnUpdate.FlatStyle = FlatStyle.Flat;
            btnUpdate.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnUpdate.ForeColor = Color.White;
            btnUpdate.Location = new Point(175, 242);
            btnUpdate.Name = "btnUpdate";
            btnUpdate.Size = new Size(150, 36);
            btnUpdate.TabIndex = 9;
            btnUpdate.Text = "Update Status";
            btnUpdate.UseVisualStyleBackColor = false;
            btnUpdate.Click += btnUpdate_Click;
            //
            // btnDelete
            //
            btnDelete.BackColor = Color.FromArgb(192, 57, 43);
            btnDelete.Cursor = Cursors.Hand;
            btnDelete.FlatAppearance.BorderSize = 0;
            btnDelete.FlatStyle = FlatStyle.Flat;
            btnDelete.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnDelete.ForeColor = Color.White;
            btnDelete.Location = new Point(15, 288);
            btnDelete.Name = "btnDelete";
            btnDelete.Size = new Size(150, 36);
            btnDelete.TabIndex = 10;
            btnDelete.Text = "Delete";
            btnDelete.UseVisualStyleBackColor = false;
            btnDelete.Click += btnDelete_Click;
            //
            // btnClear
            //
            btnClear.BackColor = Color.FromArgb(127, 140, 141);
            btnClear.Cursor = Cursors.Hand;
            btnClear.FlatAppearance.BorderSize = 0;
            btnClear.FlatStyle = FlatStyle.Flat;
            btnClear.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnClear.ForeColor = Color.White;
            btnClear.Location = new Point(175, 288);
            btnClear.Name = "btnClear";
            btnClear.Size = new Size(150, 36);
            btnClear.TabIndex = 11;
            btnClear.Text = "Clear";
            btnClear.UseVisualStyleBackColor = false;
            btnClear.Click += btnClear_Click;
            //
            // grpCash
            //
            grpCash.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            grpCash.ForeColor = Color.FromArgb(31, 78, 121);
            grpCash.Controls.Add(lblAgent);
            grpCash.Controls.Add(cmbAgent);
            grpCash.Controls.Add(lblCashAmount);
            grpCash.Controls.Add(txtCashAmount);
            grpCash.Controls.Add(btnCashIn);
            grpCash.Controls.Add(btnCashOut);
            grpCash.Location = new Point(15, 424);
            grpCash.Name = "grpCash";
            grpCash.Size = new Size(340, 205);
            grpCash.TabIndex = 2;
            grpCash.TabStop = false;
            grpCash.Text = "Add / Withdraw Money (Selected Wallet)";
            //
            // lblAgent
            //
            lblAgent.AutoSize = true;
            lblAgent.Font = new Font("Segoe UI", 9.5F);
            lblAgent.ForeColor = Color.Black;
            lblAgent.Location = new Point(15, 30);
            lblAgent.Name = "lblAgent";
            lblAgent.TabIndex = 0;
            lblAgent.Text = "Franchise Agent";
            //
            // cmbAgent
            //
            cmbAgent.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbAgent.Font = new Font("Segoe UI", 9.5F);
            cmbAgent.Location = new Point(15, 52);
            cmbAgent.Name = "cmbAgent";
            cmbAgent.Size = new Size(310, 25);
            cmbAgent.TabIndex = 1;
            //
            // lblCashAmount
            //
            lblCashAmount.AutoSize = true;
            lblCashAmount.Font = new Font("Segoe UI", 9.5F);
            lblCashAmount.ForeColor = Color.Black;
            lblCashAmount.Location = new Point(15, 86);
            lblCashAmount.Name = "lblCashAmount";
            lblCashAmount.TabIndex = 2;
            lblCashAmount.Text = "Amount (Rs)";
            //
            // txtCashAmount
            //
            txtCashAmount.Font = new Font("Segoe UI", 10F);
            txtCashAmount.Location = new Point(15, 108);
            txtCashAmount.MaxLength = 12;
            txtCashAmount.Name = "txtCashAmount";
            txtCashAmount.Size = new Size(310, 25);
            txtCashAmount.TabIndex = 3;
            //
            // btnCashIn
            //
            btnCashIn.BackColor = Color.FromArgb(39, 174, 96);
            btnCashIn.Cursor = Cursors.Hand;
            btnCashIn.FlatAppearance.BorderSize = 0;
            btnCashIn.FlatStyle = FlatStyle.Flat;
            btnCashIn.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            btnCashIn.ForeColor = Color.White;
            btnCashIn.Location = new Point(15, 148);
            btnCashIn.Name = "btnCashIn";
            btnCashIn.Size = new Size(150, 38);
            btnCashIn.TabIndex = 4;
            btnCashIn.Text = "+ Cash-In (Add)";
            btnCashIn.UseVisualStyleBackColor = false;
            btnCashIn.Click += btnCashIn_Click;
            //
            // btnCashOut
            //
            btnCashOut.BackColor = Color.FromArgb(211, 84, 0);
            btnCashOut.Cursor = Cursors.Hand;
            btnCashOut.FlatAppearance.BorderSize = 0;
            btnCashOut.FlatStyle = FlatStyle.Flat;
            btnCashOut.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            btnCashOut.ForeColor = Color.White;
            btnCashOut.Location = new Point(175, 148);
            btnCashOut.Name = "btnCashOut";
            btnCashOut.Size = new Size(150, 38);
            btnCashOut.TabIndex = 5;
            btnCashOut.Text = "- Cash-Out";
            btnCashOut.UseVisualStyleBackColor = false;
            btnCashOut.Click += btnCashOut_Click;
            //
            // lblSearch
            //
            lblSearch.AutoSize = true;
            lblSearch.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            lblSearch.ForeColor = Color.FromArgb(31, 78, 121);
            lblSearch.Location = new Point(370, 84);
            lblSearch.Name = "lblSearch";
            lblSearch.TabIndex = 3;
            lblSearch.Text = "Search:";
            //
            // txtSearch
            //
            txtSearch.Font = new Font("Segoe UI", 10F);
            txtSearch.Location = new Point(435, 80);
            txtSearch.Name = "txtSearch";
            txtSearch.Size = new Size(310, 25);
            txtSearch.TabIndex = 4;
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
            btnSearch.Location = new Point(760, 77);
            btnSearch.Name = "btnSearch";
            btnSearch.Size = new Size(95, 32);
            btnSearch.TabIndex = 5;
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
            btnShowAll.Location = new Point(865, 77);
            btnShowAll.Name = "btnShowAll";
            btnShowAll.Size = new Size(110, 32);
            btnShowAll.TabIndex = 6;
            btnShowAll.Text = "Show All";
            btnShowAll.UseVisualStyleBackColor = false;
            btnShowAll.Click += btnShowAll_Click;
            //
            // dgvWallets
            //
            headerStyle.Alignment = DataGridViewContentAlignment.MiddleLeft;
            headerStyle.BackColor = Color.FromArgb(31, 78, 121);
            headerStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            headerStyle.ForeColor = Color.White;
            dgvWallets.AllowUserToAddRows = false;
            dgvWallets.AllowUserToDeleteRows = false;
            dgvWallets.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgvWallets.BackgroundColor = Color.White;
            dgvWallets.ColumnHeadersDefaultCellStyle = headerStyle;
            dgvWallets.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dgvWallets.EnableHeadersVisualStyles = false;
            dgvWallets.Location = new Point(370, 120);
            dgvWallets.MultiSelect = false;
            dgvWallets.Name = "dgvWallets";
            dgvWallets.ReadOnly = true;
            dgvWallets.RowHeadersVisible = false;
            dgvWallets.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgvWallets.Size = new Size(735, 509);
            dgvWallets.TabIndex = 7;
            dgvWallets.CellClick += dgvWallets_CellClick;
            //
            // frmWallets
            //
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackColor = Color.FromArgb(244, 246, 249);
            ClientSize = new Size(1120, 645);
            Controls.Add(panelHeader);
            Controls.Add(grpDetails);
            Controls.Add(grpCash);
            Controls.Add(lblSearch);
            Controls.Add(txtSearch);
            Controls.Add(btnSearch);
            Controls.Add(btnShowAll);
            Controls.Add(dgvWallets);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmWallets";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Wallet Management - Digital Wallet System";
            Load += frmWallets_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            grpDetails.ResumeLayout(false);
            grpDetails.PerformLayout();
            grpCash.ResumeLayout(false);
            grpCash.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dgvWallets).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Button btnClose;
        private GroupBox grpDetails;
        private Label lblWalletID;
        private TextBox txtWalletID;
        private Label lblUser;
        private ComboBox cmbUser;
        private Label lblBalance;
        private TextBox txtBalance;
        private Label lblStatus;
        private ComboBox cmbStatus;
        private Button btnAdd;
        private Button btnUpdate;
        private Button btnDelete;
        private Button btnClear;
        private GroupBox grpCash;
        private Label lblAgent;
        private ComboBox cmbAgent;
        private Label lblCashAmount;
        private TextBox txtCashAmount;
        private Button btnCashIn;
        private Button btnCashOut;
        private Label lblSearch;
        private TextBox txtSearch;
        private Button btnSearch;
        private Button btnShowAll;
        private DataGridView dgvWallets;
    }
}
