using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmLogin : Form
    {
        public frmLogin()
        {
            InitializeComponent();
        }

        private void btnLogin_Click(object sender, EventArgs e)
        {
            string mobile = txtMobile.Text.Trim();
            string pin = txtPIN.Text.Trim();

            // Input validation
            if (mobile == "" || pin == "")
            {
                DbHelper.ShowWarning("Please enter mobile number and PIN.");
                return;
            }

            try
            {
                // Check the login through the stored procedure
                DataTable result = DbHelper.GetData("usp_LoginUser",
                    DbHelper.Param("@MobileNumber", mobile),
                    DbHelper.Param("@PIN", pin));

                if (result.Rows.Count == 0)
                {
                    DbHelper.ShowWarning("Login failed. Please try again.");
                    return;
                }

                string role = result.Rows[0]["Role"].ToString();

                if (role != "Admin")
                {
                    DbHelper.ShowWarning("Only an Admin can open this application.");
                    return;
                }

                // Remember the logged-in user
                Session.UserID = Convert.ToInt32(result.Rows[0]["UserID"]);
                Session.FullName = result.Rows[0]["FullName"].ToString();
                Session.Role = role;

                // Go to the dashboard (the login screen stays hidden until logout)
                frmDashboard dashboard = new frmDashboard();
                this.Hide();
                dashboard.ShowDialog();

                // Logged out: show the login screen again
                txtMobile.Clear();
                txtPIN.Clear();
                txtMobile.Focus();
                this.Show();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void btnExit_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }
    }
}
