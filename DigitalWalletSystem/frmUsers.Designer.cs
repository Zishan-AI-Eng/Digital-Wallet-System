using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmUsers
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
            lblUserID = new Label();
            txtUserID = new TextBox();
            lblFullName = new Label();
            txtFullName = new TextBox();
            lblMobile = new Label();
            txtMobile = new TextBox();
            lblEmail = new Label();
            txtEmail = new TextBox();
            lblCNIC = new Label();
            txtCNIC = new TextBox();
            lblPIN = new Label();
            txtPIN = new TextBox();
            lblRole = new Label();
            cmbRole = new ComboBox();
            lblStatus = new Label();
            cmbStatus = new ComboBox();
            btnAdd = new Button();
            btnUpdate = new Button();
            btnDelete = new Button();
            btnClear = new Button();
            lblSearch = new Label();
            txtSearch = new TextBox();
            btnSearch = new Button();
            btnShowAll = new Button();
            dgvUsers = new DataGridView();
            panelHeader.SuspendLayout();
            grpDetails.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dgvUsers).BeginInit();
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
            panelHeader.Size = new Size(1100, 60);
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
            lblTitle.Text = "Users Management";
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
            btnClose.Location = new Point(985, 13);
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
            grpDetails.Controls.Add(lblUserID);
            grpDetails.Controls.Add(txtUserID);
            grpDetails.Controls.Add(lblFullName);
            grpDetails.Controls.Add(txtFullName);
            grpDetails.Controls.Add(lblMobile);
            grpDetails.Controls.Add(txtMobile);
            grpDetails.Controls.Add(lblEmail);
            grpDetails.Controls.Add(txtEmail);
            grpDetails.Controls.Add(lblCNIC);
            grpDetails.Controls.Add(txtCNIC);
            grpDetails.Controls.Add(lblPIN);
            grpDetails.Controls.Add(txtPIN);
            grpDetails.Controls.Add(lblRole);
            grpDetails.Controls.Add(cmbRole);
            grpDetails.Controls.Add(lblStatus);
            grpDetails.Controls.Add(cmbStatus);
            grpDetails.Controls.Add(btnAdd);
            grpDetails.Controls.Add(btnUpdate);
            grpDetails.Controls.Add(btnDelete);
            grpDetails.Controls.Add(btnClear);
            grpDetails.Location = new Point(15, 75);
            grpDetails.Name = "grpDetails";
            grpDetails.Size = new Size(340, 554);
            grpDetails.TabIndex = 1;
            grpDetails.TabStop = false;
            grpDetails.Text = "User Details";
            //
            // lblUserID
            //
            lblUserID.AutoSize = true;
            lblUserID.Font = new Font("Segoe UI", 9.5F);
            lblUserID.ForeColor = Color.Black;
            lblUserID.Location = new Point(15, 30);
            lblUserID.Name = "lblUserID";
            lblUserID.TabIndex = 0;
            lblUserID.Text = "User ID (automatic)";
            //
            // txtUserID
            //
            txtUserID.Font = new Font("Segoe UI", 10F);
            txtUserID.Location = new Point(15, 52);
            txtUserID.Name = "txtUserID";
            txtUserID.Size = new Size(310, 25);
            txtUserID.TabIndex = 1;
            txtUserID.BackColor = Color.FromArgb(235, 235, 235);
            txtUserID.ReadOnly = true;
            txtUserID.TabStop = false;
            //
            // lblFullName
            //
            lblFullName.AutoSize = true;
            lblFullName.Font = new Font("Segoe UI", 9.5F);
            lblFullName.ForeColor = Color.Black;
            lblFullName.Location = new Point(15, 82);
            lblFullName.Name = "lblFullName";
            lblFullName.TabIndex = 2;
            lblFullName.Text = "Full Name";
            //
            // txtFullName
            //
            txtFullName.Font = new Font("Segoe UI", 10F);
            txtFullName.Location = new Point(15, 104);
            txtFullName.Name = "txtFullName";
            txtFullName.Size = new Size(310, 25);
            txtFullName.TabIndex = 3;
            txtFullName.MaxLength = 100;
            //
            // lblMobile
            //
            lblMobile.AutoSize = true;
            lblMobile.Font = new Font("Segoe UI", 9.5F);
            lblMobile.ForeColor = Color.Black;
            lblMobile.Location = new Point(15, 134);
            lblMobile.Name = "lblMobile";
            lblMobile.TabIndex = 4;
            lblMobile.Text = "Mobile Number (03XXXXXXXXX)";
            //
            // txtMobile
            //
            txtMobile.Font = new Font("Segoe UI", 10F);
            txtMobile.Location = new Point(15, 156);
            txtMobile.Name = "txtMobile";
            txtMobile.Size = new Size(310, 25);
            txtMobile.TabIndex = 5;
            txtMobile.MaxLength = 11;
            //
            // lblEmail
            //
            lblEmail.AutoSize = true;
            lblEmail.Font = new Font("Segoe UI", 9.5F);
            lblEmail.ForeColor = Color.Black;
            lblEmail.Location = new Point(15, 186);
            lblEmail.Name = "lblEmail";
            lblEmail.TabIndex = 6;
            lblEmail.Text = "Email";
            //
            // txtEmail
            //
            txtEmail.Font = new Font("Segoe UI", 10F);
            txtEmail.Location = new Point(15, 208);
            txtEmail.Name = "txtEmail";
            txtEmail.Size = new Size(310, 25);
            txtEmail.TabIndex = 7;
            txtEmail.MaxLength = 100;
            //
            // lblCNIC
            //
            lblCNIC.AutoSize = true;
            lblCNIC.Font = new Font("Segoe UI", 9.5F);
            lblCNIC.ForeColor = Color.Black;
            lblCNIC.Location = new Point(15, 238);
            lblCNIC.Name = "lblCNIC";
            lblCNIC.TabIndex = 8;
            lblCNIC.Text = "CNIC (12345-1234567-1)";
            //
            // txtCNIC
            //
            txtCNIC.Font = new Font("Segoe UI", 10F);
            txtCNIC.Location = new Point(15, 260);
            txtCNIC.Name = "txtCNIC";
            txtCNIC.Size = new Size(310, 25);
            txtCNIC.TabIndex = 9;
            txtCNIC.MaxLength = 15;
            //
            // lblPIN
            //
            lblPIN.AutoSize = true;
            lblPIN.Font = new Font("Segoe UI", 9.5F);
            lblPIN.ForeColor = Color.Black;
            lblPIN.Location = new Point(15, 290);
            lblPIN.Name = "lblPIN";
            lblPIN.TabIndex = 10;
            lblPIN.Text = "PIN (4 digits, empty = keep old)";
            //
            // txtPIN
            //
            txtPIN.Font = new Font("Segoe UI", 10F);
            txtPIN.Location = new Point(15, 312);
            txtPIN.Name = "txtPIN";
            txtPIN.Size = new Size(310, 25);
            txtPIN.TabIndex = 11;
            txtPIN.UseSystemPasswordChar = true;
            txtPIN.MaxLength = 4;
            //
            // lblRole
            //
            lblRole.AutoSize = true;
            lblRole.Font = new Font("Segoe UI", 9.5F);
            lblRole.ForeColor = Color.Black;
            lblRole.Location = new Point(15, 342);
            lblRole.Name = "lblRole";
            lblRole.TabIndex = 12;
            lblRole.Text = "Role";
            //
            // cmbRole
            //
            cmbRole.Font = new Font("Segoe UI", 10F);
            cmbRole.Location = new Point(15, 364);
            cmbRole.Name = "cmbRole";
            cmbRole.Size = new Size(310, 25);
            cmbRole.TabIndex = 13;
            cmbRole.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbRole.Items.AddRange(new object[] { "Admin", "Customer" });
            //
            // lblStatus
            //
            lblStatus.AutoSize = true;
            lblStatus.Font = new Font("Segoe UI", 9.5F);
            lblStatus.ForeColor = Color.Black;
            lblStatus.Location = new Point(15, 394);
            lblStatus.Name = "lblStatus";
            lblStatus.TabIndex = 14;
            lblStatus.Text = "Status";
            //
            // cmbStatus
            //
            cmbStatus.Font = new Font("Segoe UI", 10F);
            cmbStatus.Location = new Point(15, 416);
            cmbStatus.Name = "cmbStatus";
            cmbStatus.Size = new Size(310, 25);
            cmbStatus.TabIndex = 15;
            cmbStatus.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbStatus.Items.AddRange(new object[] { "Active", "Blocked" });
            //
            // btnAdd
            //
            btnAdd.BackColor = Color.FromArgb(39, 174, 96);
            btnAdd.Cursor = Cursors.Hand;
            btnAdd.FlatAppearance.BorderSize = 0;
            btnAdd.FlatStyle = FlatStyle.Flat;
            btnAdd.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnAdd.ForeColor = Color.White;
            btnAdd.Location = new Point(15, 454);
            btnAdd.Name = "btnAdd";
            btnAdd.Size = new Size(150, 36);
            btnAdd.TabIndex = 16;
            btnAdd.Text = "Add";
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
            btnUpdate.Location = new Point(175, 454);
            btnUpdate.Name = "btnUpdate";
            btnUpdate.Size = new Size(150, 36);
            btnUpdate.TabIndex = 17;
            btnUpdate.Text = "Update";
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
            btnDelete.Location = new Point(15, 498);
            btnDelete.Name = "btnDelete";
            btnDelete.Size = new Size(150, 36);
            btnDelete.TabIndex = 18;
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
            btnClear.Location = new Point(175, 498);
            btnClear.Name = "btnClear";
            btnClear.Size = new Size(150, 36);
            btnClear.TabIndex = 19;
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
            txtSearch.Size = new Size(295, 25);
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
            btnSearch.Location = new Point(745, 81);
            btnSearch.Name = "btnSearch";
            btnSearch.Size = new Size(90, 32);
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
            btnShowAll.Location = new Point(845, 81);
            btnShowAll.Name = "btnShowAll";
            btnShowAll.Size = new Size(110, 32);
            btnShowAll.TabIndex = 5;
            btnShowAll.Text = "Show All";
            btnShowAll.UseVisualStyleBackColor = false;
            btnShowAll.Click += btnShowAll_Click;
            //
            // dgvUsers
            //
            headerStyle.Alignment = DataGridViewContentAlignment.MiddleLeft;
            headerStyle.BackColor = Color.FromArgb(31, 78, 121);
            headerStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            headerStyle.ForeColor = Color.White;
            dgvUsers.AllowUserToAddRows = false;
            dgvUsers.AllowUserToDeleteRows = false;
            dgvUsers.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgvUsers.BackgroundColor = Color.White;
            dgvUsers.ColumnHeadersDefaultCellStyle = headerStyle;
            dgvUsers.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dgvUsers.EnableHeadersVisualStyles = false;
            dgvUsers.Location = new Point(370, 125);
            dgvUsers.MultiSelect = false;
            dgvUsers.Name = "dgvUsers";
            dgvUsers.ReadOnly = true;
            dgvUsers.RowHeadersVisible = false;
            dgvUsers.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgvUsers.Size = new Size(715, 504);
            dgvUsers.TabIndex = 6;
            dgvUsers.CellClick += dgvUsers_CellClick;
            //
            // frmUsers
            //
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackColor = Color.FromArgb(244, 246, 249);
            ClientSize = new Size(1100, 644);
            Controls.Add(panelHeader);
            Controls.Add(grpDetails);
            Controls.Add(lblSearch);
            Controls.Add(txtSearch);
            Controls.Add(btnSearch);
            Controls.Add(btnShowAll);
            Controls.Add(dgvUsers);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmUsers";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Users - Digital Wallet System";
            Load += frmUsers_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            grpDetails.ResumeLayout(false);
            grpDetails.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dgvUsers).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Button btnClose;
        private GroupBox grpDetails;
        private Label lblUserID;
        private TextBox txtUserID;
        private Label lblFullName;
        private TextBox txtFullName;
        private Label lblMobile;
        private TextBox txtMobile;
        private Label lblEmail;
        private TextBox txtEmail;
        private Label lblCNIC;
        private TextBox txtCNIC;
        private Label lblPIN;
        private TextBox txtPIN;
        private Label lblRole;
        private ComboBox cmbRole;
        private Label lblStatus;
        private ComboBox cmbStatus;
        private Button btnAdd;
        private Button btnUpdate;
        private Button btnDelete;
        private Button btnClear;
        private Label lblSearch;
        private TextBox txtSearch;
        private Button btnSearch;
        private Button btnShowAll;
        private DataGridView dgvUsers;
    }
}
