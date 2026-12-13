using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmDashboard : Form
    {
        public frmDashboard()
        {
            InitializeComponent();
        }

        private void frmDashboard_Load(object sender, EventArgs e)
        {
            lblWelcome.Text = "Welcome, " + Session.FullName + " (" + Session.Role + ")";
            LoadSummary();
        }

        private void LoadSummary()
        {
            try
            {
                DataTable table = DbHelper.GetData("usp_DashboardSummary");
                if (table.Rows.Count == 0)
                    return;

                DataRow row = table.Rows[0];

                lblUsersValue.Text = row["TotalUsers"].ToString();
                lblWalletsValue.Text = row["TotalWallets"].ToString();
                lblBalanceValue.Text = "Rs " + Convert.ToDecimal(row["TotalBalance"]).ToString("N0");
                lblTransactionsValue.Text = row["TotalTransactions"].ToString();
                lblBillsValue.Text = row["TotalBillPayments"].ToString();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void OpenScreen(Form screen)
        {
            using (screen)
            {
                screen.ShowDialog();
            }
            LoadSummary();
        }

        // ---------- 5 Core System Modules ----------

        private void btnUsers_Click(object sender, EventArgs e)
        {
            OpenScreen(new frmUsers());
        }

        private void btnWallets_Click(object sender, EventArgs e)
        {
            OpenScreen(new frmWallets());
        }

        private void btnTransactions_Click(object sender, EventArgs e)
        {
            OpenScreen(new frmTransactions());
        }

        private void btnBillPayments_Click(object sender, EventArgs e)
        {
            OpenScreen(new frmBillPayments());
        }

        private void btnReports_Click(object sender, EventArgs e)
        {
            OpenScreen(new frmReports());
        }

        // ---------- Logout ----------

        private void btnLogout_Click(object sender, EventArgs e)
        {
            this.Close();
        }

        private void frmDashboard_FormClosing(object sender, FormClosingEventArgs e)
        {
            if (Session.UserID > 0)
            {
                try
                {
                    DbHelper.RunProcedure("usp_InsertLog",
                        DbHelper.Param("@UserID", Session.UserID),
                        DbHelper.Param("@ActivityType", "Logout"));
                }
                catch
                {
                    // Ignore logging failure during logout
                }
            }

            Session.UserID = 0;
            Session.FullName = "";
            Session.Role = "";
        }
    }
}
