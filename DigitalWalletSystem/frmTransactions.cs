using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmTransactions : Form
    {
        public frmTransactions()
        {
            InitializeComponent();
        }

        private void frmTransactions_Load(object sender, EventArgs e)
        {
            cmbTxType.SelectedIndex = 0;    // Send Money
            LoadSourceWallets();
            LoadTargetOptions();
            LoadTransactions();
        }

        // ---------- Dropdown & Grid Loaders ----------

        private void LoadSourceWallets()
        {
            try
            {
                DataTable wallets = DbHelper.GetData("usp_GetWalletsDropdown");
                cmbFromWallet.DataSource = wallets;
                cmbFromWallet.DisplayMember = "DisplayName";
                cmbFromWallet.ValueMember = "WalletID";
                cmbFromWallet.SelectedIndex = -1;
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void LoadTargetOptions()
        {
            try
            {
                string mode = cmbTxType.Text;
                if (mode == "Transfer to Bank")
                {
                    lblFromWallet.Text = "From Wallet";
                    lblTarget.Text = "Target Bank Account";

                    DataTable banks = DbHelper.GetData("usp_GetBankAccountsDropdown");
                    cmbTarget.DataSource = banks;
                    cmbTarget.DisplayMember = "DisplayName";
                    cmbTarget.ValueMember = "BankAccountID";
                    cmbTarget.SelectedIndex = -1;
                }
                else
                {
                    lblFromWallet.Text = mode == "Send Money" ? "Sender Wallet" : "From Payer Wallet";
                    lblTarget.Text = mode == "Send Money" ? "Receiver Wallet" : "Receive Into Wallet";

                    DataTable targetWallets = DbHelper.GetData("usp_GetWalletsDropdown");
                    cmbTarget.DataSource = targetWallets;
                    cmbTarget.DisplayMember = "DisplayName";
                    cmbTarget.ValueMember = "WalletID";
                    cmbTarget.SelectedIndex = -1;
                }
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ShowTable(DataTable table)
        {
            dgvTransactions.DataSource = table;

            if (dgvTransactions.Columns.Contains("Amount"))
            {
                dgvTransactions.Columns["Amount"].DefaultCellStyle.Format = "N2";
            }
            if (dgvTransactions.Columns.Contains("TransactionDate"))
            {
                dgvTransactions.Columns["TransactionDate"].DefaultCellStyle.Format = "yyyy-MM-dd HH:mm";
            }
        }

        private void LoadTransactions()
        {
            try
            {
                ShowTable(DbHelper.GetData("usp_ViewTransactions"));
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ClearFields()
        {
            cmbFromWallet.SelectedIndex = -1;
            cmbTarget.SelectedIndex = -1;
            txtAmount.Clear();
            txtDescription.Clear();
            dgvTransactions.ClearSelection();
        }

        // ---------- Events ----------

        private void cmbTxType_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadTargetOptions();
        }

        private void btnSubmit_Click(object sender, EventArgs e)
        {
            if (cmbFromWallet.SelectedValue == null || cmbTarget.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select both source wallet and destination.");
                return;
            }

            decimal amount;
            if (!decimal.TryParse(txtAmount.Text.Trim(), out amount) || amount <= 0)
            {
                DbHelper.ShowWarning("Please enter a valid amount greater than 0.");
                txtAmount.Focus();
                return;
            }

            string mode = cmbTxType.Text;
            int fromWalletId = Convert.ToInt32(cmbFromWallet.SelectedValue);
            int targetId = Convert.ToInt32(cmbTarget.SelectedValue);
            string desc = txtDescription.Text.Trim();

            try
            {
                if (mode == "Transfer to Bank")
                {
                    DbHelper.RunProcedure("usp_BankTransfer",
                        DbHelper.Param("@SenderWalletID", fromWalletId),
                        DbHelper.Param("@BankAccountID", targetId),
                        DbHelper.Param("@Amount", amount),
                        DbHelper.Param("@Description", desc == "" ? "Transfer to bank account" : desc));

                    DbHelper.ShowSuccess("Bank transfer of Rs " + amount.ToString("N2") + " completed successfully.");
                }
                else
                {
                    string sqlTxType = mode == "Send Money" ? "Send" : "Receive";

                    DbHelper.RunProcedure("usp_WalletTransfer",
                        DbHelper.Param("@SenderWalletID", fromWalletId),
                        DbHelper.Param("@ReceiverWalletID", targetId),
                        DbHelper.Param("@Amount", amount),
                        DbHelper.Param("@TransactionType", sqlTxType),
                        DbHelper.Param("@Description", desc));

                    DbHelper.ShowSuccess(mode + " of Rs " + amount.ToString("N2") + " completed successfully.");
                }

                LoadSourceWallets();
                LoadTargetOptions();
                LoadTransactions();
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
                DataTable table = DbHelper.GetData("usp_SearchTransactions",
                    DbHelper.Param("@SearchText", txtSearch.Text.Trim()));

                ShowTable(table);

                if (table.Rows.Count == 0)
                {
                    MessageBox.Show("No matching transactions found.", "Search",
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
            LoadTransactions();
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
