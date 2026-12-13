using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmBillPayments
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
            lblPaymentType = new Label();
            cmbPaymentType = new ComboBox();
            lblWallet = new Label();
            cmbWallet = new ComboBox();
            lblBiller = new Label();
            cmbBiller = new ComboBox();
            lblConsumer = new Label();
            txtConsumer = new TextBox();
            lblAmount = new Label();
            txtAmount = new TextBox();
            btnPay = new Button();
            btnClear = new Button();
            lblSearch = new Label();
            txtSearch = new TextBox();
            btnSearch = new Button();
            btnShowAll = new Button();
            dgvBills = new DataGridView();
            panelHeader.SuspendLayout();
            grpDetails.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dgvBills).BeginInit();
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
            lblTitle.Text = "Bill Payment & Mobile Top-up";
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
            grpDetails.Controls.Add(lblPaymentType);
            grpDetails.Controls.Add(cmbPaymentType);
            grpDetails.Controls.Add(lblWallet);
            grpDetails.Controls.Add(cmbWallet);
            grpDetails.Controls.Add(lblBiller);
            grpDetails.Controls.Add(cmbBiller);
            grpDetails.Controls.Add(lblConsumer);
            grpDetails.Controls.Add(txtConsumer);
            grpDetails.Controls.Add(lblAmount);
            grpDetails.Controls.Add(txtAmount);
            grpDetails.Controls.Add(btnPay);
            grpDetails.Controls.Add(btnClear);
            grpDetails.Location = new Point(15, 75);
            grpDetails.Name = "grpDetails";
            grpDetails.Size = new Size(340, 480);
            grpDetails.TabIndex = 1;
            grpDetails.TabStop = false;
            grpDetails.Text = "Pay Utility Bill / Mobile Load";
            //
            // lblPaymentType
            //
            lblPaymentType.AutoSize = true;
            lblPaymentType.Font = new Font("Segoe UI", 9.5F);
            lblPaymentType.ForeColor = Color.Black;
            lblPaymentType.Location = new Point(15, 32);
            lblPaymentType.Name = "lblPaymentType";
            lblPaymentType.TabIndex = 0;
            lblPaymentType.Text = "Payment Type";
            //
            // cmbPaymentType
            //
            cmbPaymentType.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbPaymentType.Font = new Font("Segoe UI", 10F);
            cmbPaymentType.Items.AddRange(new object[] { "Utility Bill", "Mobile Top-up" });
            cmbPaymentType.Location = new Point(15, 54);
            cmbPaymentType.Name = "cmbPaymentType";
            cmbPaymentType.Size = new Size(310, 25);
            cmbPaymentType.TabIndex = 1;
            cmbPaymentType.SelectedIndexChanged += cmbPaymentType_SelectedIndexChanged;
            //
            // lblWallet
            //
            lblWallet.AutoSize = true;
            lblWallet.Font = new Font("Segoe UI", 9.5F);
            lblWallet.ForeColor = Color.Black;
            lblWallet.Location = new Point(15, 92);
            lblWallet.Name = "lblWallet";
            lblWallet.TabIndex = 2;
            lblWallet.Text = "Pay From Wallet";
            //
            // cmbWallet
            //
            cmbWallet.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbWallet.Font = new Font("Segoe UI", 9.5F);
            cmbWallet.Location = new Point(15, 114);
            cmbWallet.Name = "cmbWallet";
            cmbWallet.Size = new Size(310, 25);
            cmbWallet.TabIndex = 3;
            //
            // lblBiller
            //
            lblBiller.AutoSize = true;
            lblBiller.Font = new Font("Segoe UI", 9.5F);
            lblBiller.ForeColor = Color.Black;
            lblBiller.Location = new Point(15, 152);
            lblBiller.Name = "lblBiller";
            lblBiller.TabIndex = 4;
            lblBiller.Text = "Company / Operator (Biller)";
            //
            // cmbBiller
            //
            cmbBiller.DropDownStyle = ComboBoxStyle.DropDownList;
            cmbBiller.Font = new Font("Segoe UI", 10F);
            cmbBiller.Location = new Point(15, 174);
            cmbBiller.Name = "cmbBiller";
            cmbBiller.Size = new Size(310, 25);
            cmbBiller.TabIndex = 5;
            //
            // lblConsumer
            //
            lblConsumer.AutoSize = true;
            lblConsumer.Font = new Font("Segoe UI", 9.5F);
            lblConsumer.ForeColor = Color.Black;
            lblConsumer.Location = new Point(15, 212);
            lblConsumer.Name = "lblConsumer";
            lblConsumer.TabIndex = 6;
            lblConsumer.Text = "Consumer / Reference Number";
            //
            // txtConsumer
            //
            txtConsumer.Font = new Font("Segoe UI", 10F);
            txtConsumer.Location = new Point(15, 234);
            txtConsumer.MaxLength = 20;
            txtConsumer.Name = "txtConsumer";
            txtConsumer.Size = new Size(310, 25);
            txtConsumer.TabIndex = 7;
            //
            // lblAmount
            //
            lblAmount.AutoSize = true;
            lblAmount.Font = new Font("Segoe UI", 9.5F);
            lblAmount.ForeColor = Color.Black;
            lblAmount.Location = new Point(15, 272);
            lblAmount.Name = "lblAmount";
            lblAmount.TabIndex = 8;
            lblAmount.Text = "Amount (Rs)";
            //
            // txtAmount
            //
            txtAmount.Font = new Font("Segoe UI", 10F);
            txtAmount.Location = new Point(15, 294);
            txtAmount.MaxLength = 12;
            txtAmount.Name = "txtAmount";
            txtAmount.Size = new Size(310, 25);
            txtAmount.TabIndex = 9;
            //
            // btnPay
            //
            btnPay.BackColor = Color.FromArgb(39, 174, 96);
            btnPay.Cursor = Cursors.Hand;
            btnPay.FlatAppearance.BorderSize = 0;
            btnPay.FlatStyle = FlatStyle.Flat;
            btnPay.Font = new Font("Segoe UI", 10F, FontStyle.Bold);
            btnPay.ForeColor = Color.White;
            btnPay.Location = new Point(15, 344);
            btnPay.Name = "btnPay";
            btnPay.Size = new Size(310, 42);
            btnPay.TabIndex = 10;
            btnPay.Text = "Pay Now";
            btnPay.UseVisualStyleBackColor = false;
            btnPay.Click += btnPay_Click;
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
            // dgvBills
            //
            headerStyle.Alignment = DataGridViewContentAlignment.MiddleLeft;
            headerStyle.BackColor = Color.FromArgb(31, 78, 121);
            headerStyle.Font = new Font("Segoe UI", 9.5F, FontStyle.Bold);
            headerStyle.ForeColor = Color.White;
            dgvBills.AllowUserToAddRows = false;
            dgvBills.AllowUserToDeleteRows = false;
            dgvBills.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgvBills.BackgroundColor = Color.White;
            dgvBills.ColumnHeadersDefaultCellStyle = headerStyle;
            dgvBills.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dgvBills.EnableHeadersVisualStyles = false;
            dgvBills.Location = new Point(370, 125);
            dgvBills.MultiSelect = false;
            dgvBills.Name = "dgvBills";
            dgvBills.ReadOnly = true;
            dgvBills.RowHeadersVisible = false;
            dgvBills.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgvBills.Size = new Size(765, 430);
            dgvBills.TabIndex = 6;
            //
            // frmBillPayments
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
            Controls.Add(dgvBills);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmBillPayments";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Bill Payment & Top-up - Digital Wallet System";
            Load += frmBillPayments_Load;
            panelHeader.ResumeLayout(false);
            panelHeader.PerformLayout();
            grpDetails.ResumeLayout(false);
            grpDetails.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dgvBills).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Button btnClose;
        private GroupBox grpDetails;
        private Label lblPaymentType;
        private ComboBox cmbPaymentType;
        private Label lblWallet;
        private ComboBox cmbWallet;
        private Label lblBiller;
        private ComboBox cmbBiller;
        private Label lblConsumer;
        private TextBox txtConsumer;
        private Label lblAmount;
        private TextBox txtAmount;
        private Button btnPay;
        private Button btnClear;
        private Label lblSearch;
        private TextBox txtSearch;
        private Button btnSearch;
        private Button btnShowAll;
        private DataGridView dgvBills;
    }
}
