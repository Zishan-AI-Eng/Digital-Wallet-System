using System;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    partial class frmLogin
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
            lblSubtitle = new Label();
            lblMobile = new Label();
            txtMobile = new TextBox();
            lblPIN = new Label();
            txtPIN = new TextBox();
            btnLogin = new Button();
            btnExit = new Button();
            lblHint = new Label();
            panelHeader.SuspendLayout();
            SuspendLayout();
            //
            // panelHeader
            //
            panelHeader.BackColor = Color.FromArgb(31, 78, 121);
            panelHeader.Controls.Add(lblTitle);
            panelHeader.Controls.Add(lblSubtitle);
            panelHeader.Dock = DockStyle.Top;
            panelHeader.Location = new Point(0, 0);
            panelHeader.Name = "panelHeader";
            panelHeader.Size = new Size(420, 110);
            panelHeader.TabIndex = 0;
            //
            // lblTitle
            //
            lblTitle.Font = new Font("Segoe UI", 18F, FontStyle.Bold);
            lblTitle.ForeColor = Color.White;
            lblTitle.Location = new Point(0, 20);
            lblTitle.Name = "lblTitle";
            lblTitle.Size = new Size(420, 40);
            lblTitle.TabIndex = 0;
            lblTitle.Text = "Digital Wallet System";
            lblTitle.TextAlign = ContentAlignment.MiddleCenter;
            //
            // lblSubtitle
            //
            lblSubtitle.Font = new Font("Segoe UI", 10F);
            lblSubtitle.ForeColor = Color.FromArgb(255, 192, 0);
            lblSubtitle.Location = new Point(0, 62);
            lblSubtitle.Name = "lblSubtitle";
            lblSubtitle.Size = new Size(420, 25);
            lblSubtitle.TabIndex = 1;
            lblSubtitle.Text = "EasyPaisa-like Mobile Wallet Platform";
            lblSubtitle.TextAlign = ContentAlignment.MiddleCenter;
            //
            // lblMobile
            //
            lblMobile.AutoSize = true;
            lblMobile.Font = new Font("Segoe UI", 10F);
            lblMobile.Location = new Point(50, 140);
            lblMobile.Name = "lblMobile";
            lblMobile.TabIndex = 1;
            lblMobile.Text = "Mobile Number";
            //
            // txtMobile
            //
            txtMobile.Font = new Font("Segoe UI", 11F);
            txtMobile.Location = new Point(50, 165);
            txtMobile.MaxLength = 11;
            txtMobile.Name = "txtMobile";
            txtMobile.Size = new Size(320, 27);
            txtMobile.TabIndex = 2;
            //
            // lblPIN
            //
            lblPIN.AutoSize = true;
            lblPIN.Font = new Font("Segoe UI", 10F);
            lblPIN.Location = new Point(50, 215);
            lblPIN.Name = "lblPIN";
            lblPIN.TabIndex = 3;
            lblPIN.Text = "PIN";
            //
            // txtPIN
            //
            txtPIN.Font = new Font("Segoe UI", 11F);
            txtPIN.Location = new Point(50, 240);
            txtPIN.MaxLength = 20;
            txtPIN.Name = "txtPIN";
            txtPIN.Size = new Size(320, 27);
            txtPIN.TabIndex = 4;
            txtPIN.UseSystemPasswordChar = true;
            //
            // btnLogin
            //
            btnLogin.BackColor = Color.FromArgb(31, 78, 121);
            btnLogin.Cursor = Cursors.Hand;
            btnLogin.FlatAppearance.BorderSize = 0;
            btnLogin.FlatStyle = FlatStyle.Flat;
            btnLogin.Font = new Font("Segoe UI", 11F, FontStyle.Bold);
            btnLogin.ForeColor = Color.White;
            btnLogin.Location = new Point(50, 295);
            btnLogin.Name = "btnLogin";
            btnLogin.Size = new Size(320, 42);
            btnLogin.TabIndex = 5;
            btnLogin.Text = "Login";
            btnLogin.UseVisualStyleBackColor = false;
            btnLogin.Click += btnLogin_Click;
            //
            // btnExit
            //
            btnExit.Cursor = Cursors.Hand;
            btnExit.FlatStyle = FlatStyle.Flat;
            btnExit.Font = new Font("Segoe UI", 10F);
            btnExit.Location = new Point(50, 347);
            btnExit.Name = "btnExit";
            btnExit.Size = new Size(320, 36);
            btnExit.TabIndex = 6;
            btnExit.Text = "Exit";
            btnExit.UseVisualStyleBackColor = true;
            btnExit.Click += btnExit_Click;
            //
            // lblHint
            //
            lblHint.ForeColor = Color.Gray;
            lblHint.Location = new Point(0, 398);
            lblHint.Name = "lblHint";
            lblHint.Size = new Size(420, 20);
            lblHint.TabIndex = 7;
            lblHint.Text = "Admin login only";
            lblHint.TextAlign = ContentAlignment.MiddleCenter;
            //
            // frmLogin
            //
            AcceptButton = btnLogin;
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(420, 430);
            Controls.Add(panelHeader);
            Controls.Add(lblMobile);
            Controls.Add(txtMobile);
            Controls.Add(lblPIN);
            Controls.Add(txtPIN);
            Controls.Add(btnLogin);
            Controls.Add(btnExit);
            Controls.Add(lblHint);
            FormBorderStyle = FormBorderStyle.FixedSingle;
            MaximizeBox = false;
            Name = "frmLogin";
            StartPosition = FormStartPosition.CenterScreen;
            Text = "Login - Digital Wallet System";
            panelHeader.ResumeLayout(false);
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Panel panelHeader;
        private Label lblTitle;
        private Label lblSubtitle;
        private Label lblMobile;
        private TextBox txtMobile;
        private Label lblPIN;
        private TextBox txtPIN;
        private Button btnLogin;
        private Button btnExit;
        private Label lblHint;
    }
}
