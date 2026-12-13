using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmBillPayments : Form
    {
        public frmBillPayments()
        {
            InitializeComponent();
        }

        private void frmBillPayments_Load(object sender, EventArgs e)
        {
            LoadWalletsList();
            cmbPaymentType.SelectedIndex = 0;    // Utility Bill (triggers LoadBillersList)
            LoadBillPayments();
        }

        // ---------- Helpers ----------

        private void LoadWalletsList()
        {
            try
            {
                DataTable wallets = DbHelper.GetData("usp_GetWalletsDropdown");
                cmbWallet.DataSource = wallets;
                cmbWallet.DisplayMember = "DisplayName";
                cmbWallet.ValueMember = "WalletID";
                cmbWallet.SelectedIndex = -1;
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void LoadBillersList()
        {
            try
            {
                string paymentType = cmbPaymentType.Text;
                lblConsumer.Text = paymentType == "Mobile Top-up"
                    ? "Mobile Number (03XXXXXXXXX)"
                    : "Consumer / Reference Number";

                DataTable billers = DbHelper.GetData("usp_GetBillersDropdown",
                    DbHelper.Param("@PaymentType", paymentType));

                cmbBiller.DataSource = billers;
                cmbBiller.DisplayMember = "DisplayName";
                cmbBiller.ValueMember = "BillerID";
                cmbBiller.SelectedIndex = -1;
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ShowTable(DataTable table)
        {
            dgvBills.DataSource = table;

            if (dgvBills.Columns.Contains("Amount"))
            {
                dgvBills.Columns["Amount"].DefaultCellStyle.Format = "N2";
            }
            if (dgvBills.Columns.Contains("PaymentDate"))
            {
                dgvBills.Columns["PaymentDate"].DefaultCellStyle.Format = "yyyy-MM-dd HH:mm";
            }
        }

        private void LoadBillPayments()
        {
            try
            {
                ShowTable(DbHelper.GetData("usp_ViewBillPayments"));
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ClearFields()
        {
            cmbWallet.SelectedIndex = -1;
            cmbBiller.SelectedIndex = -1;
            txtConsumer.Clear();
            txtAmount.Clear();
            dgvBills.ClearSelection();
        }

        private bool IsOnlyDigits(string text)
        {
            foreach (char c in text)
            {
                if (!char.IsDigit(c))
                    return false;
            }
            return true;
        }

        // ---------- Events ----------

        private void cmbPaymentType_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadBillersList();
        }

        private void btnPay_Click(object sender, EventArgs e)
        {
            if (cmbWallet.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select a wallet to pay from.");
                return;
            }

            if (cmbBiller.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select a biller or mobile operator.");
                return;
            }

            string consumer = txtConsumer.Text.Trim();
            string paymentType = cmbPaymentType.Text;

            if (consumer == "")
            {
                DbHelper.ShowWarning("Please enter the consumer or mobile number.");
                txtConsumer.Focus();
                return;
            }

            if (paymentType == "Mobile Top-up" &&
                (consumer.Length != 11 || !consumer.StartsWith("03") || !IsOnlyDigits(consumer)))
            {
                DbHelper.ShowWarning("Mobile top-up number must be 11 digits and start with 03.");
                txtConsumer.Focus();
                return;
            }

            decimal amount;
            if (!decimal.TryParse(txtAmount.Text.Trim(), out amount) || amount <= 0)
            {
                DbHelper.ShowWarning("Please enter a valid amount greater than 0.");
                txtAmount.Focus();
                return;
            }

            try
            {
                DbHelper.RunProcedure("usp_PayBill",
                    DbHelper.Param("@WalletID", Convert.ToInt32(cmbWallet.SelectedValue)),
                    DbHelper.Param("@BillerID", Convert.ToInt32(cmbBiller.SelectedValue)),
                    DbHelper.Param("@ConsumerNumber", consumer),
                    DbHelper.Param("@PaymentType", paymentType),
                    DbHelper.Param("@Amount", amount));

                DbHelper.ShowSuccess(paymentType + " of Rs " + amount.ToString("N2") + " paid successfully.");
                LoadWalletsList();
                LoadBillPayments();
                ClearFields();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void btnClear_Click(object sender, EventArgs e)
        {
            ClearFields();
        }

        private void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable table = DbHelper.GetData("usp_SearchBillPayments",
                    DbHelper.Param("@SearchText", txtSearch.Text.Trim()));

                ShowTable(table);

                if (table.Rows.Count == 0)
                {
                    MessageBox.Show("No matching payment records found.", "Search",
                        MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void txtSearch_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                btnSearch.PerformClick();
                e.SuppressKeyPress = true;
            }
        }

        private void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Clear();
            LoadBillPayments();
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
