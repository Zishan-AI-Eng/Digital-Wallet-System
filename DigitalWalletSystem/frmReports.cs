using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmReports : Form
    {
        private string currentReport = "Transactions";

        public frmReports()
        {
            InitializeComponent();
        }

        private void frmReports_Load(object sender, EventArgs e)
        {
            SelectReport("Transactions");
        }

        private void SelectReport(string reportType)
        {
            currentReport = reportType;
            txtSearch.Clear();

            Color activeColor = Color.FromArgb(31, 78, 121);
            Color inactiveColor = Color.FromArgb(127, 140, 141);

            btnTxReport.BackColor = reportType == "Transactions" ? activeColor : inactiveColor;
            btnActivityReport.BackColor = reportType == "UserActivity" ? activeColor : inactiveColor;
            btnWalletReport.BackColor = reportType == "WalletBalances" ? activeColor : inactiveColor;

            LoadReportData();
        }

        private void LoadReportData()
        {
            try
            {
                DataTable table = DbHelper.GetData("usp_GetSystemReport",
                    DbHelper.Param("@ReportType", currentReport),
                    DbHelper.Param("@SearchText", txtSearch.Text.Trim()));

                dgvReport.DataSource = table;
                FormatColumns();
                UpdateSummary(table);
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void FormatColumns()
        {
            if (dgvReport.Columns.Contains("Amount"))
                dgvReport.Columns["Amount"].DefaultCellStyle.Format = "N2";

            if (dgvReport.Columns.Contains("Balance"))
                dgvReport.Columns["Balance"].DefaultCellStyle.Format = "N2";

            if (dgvReport.Columns.Contains("TransactionDate"))
                dgvReport.Columns["TransactionDate"].DefaultCellStyle.Format = "yyyy-MM-dd HH:mm";

            if (dgvReport.Columns.Contains("ActivityDate"))
                dgvReport.Columns["ActivityDate"].DefaultCellStyle.Format = "yyyy-MM-dd HH:mm";

            if (dgvReport.Columns.Contains("CreatedDate"))
                dgvReport.Columns["CreatedDate"].DefaultCellStyle.Format = "yyyy-MM-dd";
        }

        private void UpdateSummary(DataTable table)
        {
            if (currentReport == "Transactions")
            {
                decimal totalSuccess = 0;
                int successCount = 0;
                foreach (DataRow r in table.Rows)
                {
                    if (Convert.ToString(r["Status"]) == "Success")
                    {
                        successCount++;
                        totalSuccess += Convert.ToDecimal(r["Amount"]);
                    }
                }
                lblSummary.Text = "Transaction Report (SQL View: vw_TransactionReports)   |   Records: "
                    + table.Rows.Count + "   |   Successful: " + successCount
                    + "   |   Successful Volume: Rs " + totalSuccess.ToString("N2");
            }
            else if (currentReport == "UserActivity")
            {
                int logins = 0, registrations = 0, updates = 0;
                foreach (DataRow r in table.Rows)
                {
                    string act = Convert.ToString(r["ActivityType"]);
                    if (act == "Login") logins++;
                    else if (act == "Registration") registrations++;
                    else if (act == "Profile Update" || act == "PIN Change") updates++;
                }
                lblSummary.Text = "User Activity Report (SQL View: vw_UserActivityReports)   |   Total Logs: "
                    + table.Rows.Count + "   |   Logins: " + logins
                    + "   |   Registrations: " + registrations
                    + "   |   Profile/PIN Updates: " + updates;
            }
            else
            {
                decimal totalBalance = 0;
                int activeCount = 0;
                foreach (DataRow r in table.Rows)
                {
                    totalBalance += Convert.ToDecimal(r["Balance"]);
                    if (Convert.ToString(r["WalletStatus"]) == "Active")
                        activeCount++;
                }
                lblSummary.Text = "Wallet Balances Report (SQL View: vw_WalletBalanceReports)   |   Wallets: "
                    + table.Rows.Count + "   |   Active: " + activeCount
                    + "   |   Combined Balance: Rs " + totalBalance.ToString("N2");
            }
        }

        // ---------- Buttons ----------

        private void btnTxReport_Click(object sender, EventArgs e)
        {
            SelectReport("Transactions");
        }

        private void btnActivityReport_Click(object sender, EventArgs e)
        {
            SelectReport("UserActivity");
        }

        private void btnWalletReport_Click(object sender, EventArgs e)
        {
            SelectReport("WalletBalances");
        }

        private void btnSearch_Click(object sender, EventArgs e)
        {
            LoadReportData();
        }

        private void txtSearch_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                btnSearch.PerformClick();
                e.SuppressKeyPress = true;
            }
        }

        private void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Clear();
            LoadReportData();
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
