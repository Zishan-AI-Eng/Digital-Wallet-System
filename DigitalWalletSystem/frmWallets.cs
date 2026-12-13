using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmWallets : Form
    {
        public frmWallets()
        {
            InitializeComponent();
        }

        private void frmWallets_Load(object sender, EventArgs e)
        {
            LoadUsersList();
            LoadAgentsList();
            cmbStatus.SelectedIndex = 0;    // Active
            LoadWallets();
        }

        // ---------- Helper methods ----------

        private void LoadUsersList()
        {
            try
            {
                DataTable users = DbHelper.GetData("usp_ViewUsers");
                cmbUser.DataSource = users;
                cmbUser.DisplayMember = "FullName";
                cmbUser.ValueMember = "UserID";
                cmbUser.SelectedIndex = -1;
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void LoadAgentsList()
        {
            try
            {
                DataTable agents = DbHelper.GetData("usp_GetActiveAgents");
                cmbAgent.DataSource = agents;
                cmbAgent.DisplayMember = "DisplayName";
                cmbAgent.ValueMember = "AgentID";
                if (agents.Rows.Count > 0)
                    cmbAgent.SelectedIndex = 0;
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ShowTable(DataTable table)
        {
            dgvWallets.DataSource = table;

            if (dgvWallets.Columns.Contains("CreatedDate"))
            {
                dgvWallets.Columns["CreatedDate"].DefaultCellStyle.Format = "yyyy-MM-dd";
            }
            if (dgvWallets.Columns.Contains("Balance"))
            {
                dgvWallets.Columns["Balance"].DefaultCellStyle.Format = "N2";
            }
        }

        private void LoadWallets()
        {
            try
            {
                ShowTable(DbHelper.GetData("usp_ViewWallets"));
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ClearFields()
        {
            txtWalletID.Clear();
            cmbUser.Enabled = true;
            cmbUser.SelectedIndex = -1;
            txtBalance.ReadOnly = false;
            txtBalance.Clear();
            cmbStatus.SelectedIndex = 0;
            txtCashAmount.Clear();
            dgvWallets.ClearSelection();
        }

        // ---------- Wallet CRUD Buttons ----------

        // INSERT
        private void btnAdd_Click(object sender, EventArgs e)
        {
            if (txtWalletID.Text != "")
            {
                DbHelper.ShowWarning("Click 'Clear' first to create a new wallet.");
                return;
            }

            if (cmbUser.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select a user.");
                return;
            }

            decimal balance;
            if (!decimal.TryParse(txtBalance.Text.Trim(), out balance) || balance < 0)
            {
                DbHelper.ShowWarning("Opening balance must be a number (0 or more).");
                txtBalance.Focus();
                return;
            }

            try
            {
                DbHelper.RunProcedure("usp_InsertWallet",
                    DbHelper.Param("@UserID", Convert.ToInt32(cmbUser.SelectedValue)),
                    DbHelper.Param("@Balance", balance),
                    DbHelper.Param("@Status", cmbStatus.Text));

                DbHelper.ShowSuccess("Wallet created successfully.");
                LoadWallets();
                ClearFields();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        // UPDATE STATUS
        private void btnUpdate_Click(object sender, EventArgs e)
        {
            if (txtWalletID.Text == "")
            {
                DbHelper.ShowWarning("Please click a wallet in the table first.");
                return;
            }

            try
            {
                DbHelper.RunProcedure("usp_UpdateWallet",
                    DbHelper.Param("@WalletID", Convert.ToInt32(txtWalletID.Text)),
                    DbHelper.Param("@Status", cmbStatus.Text));

                DbHelper.ShowSuccess("Wallet status updated successfully.");
                LoadWallets();
                ClearFields();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        // DELETE
        private void btnDelete_Click(object sender, EventArgs e)
        {
            if (txtWalletID.Text == "")
            {
                DbHelper.ShowWarning("Please click a wallet in the table first.");
                return;
            }

            DialogResult answer = MessageBox.Show(
                "Are you sure you want to delete wallet #" + txtWalletID.Text + "?",
                "Confirm delete", MessageBoxButtons.YesNo, MessageBoxIcon.Question);

            if (answer != DialogResult.Yes)
                return;

            try
            {
                DbHelper.RunProcedure("usp_DeleteWallet",
                    DbHelper.Param("@WalletID", Convert.ToInt32(txtWalletID.Text)));

                DbHelper.ShowSuccess("Wallet deleted successfully.");
                LoadWallets();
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

        // ---------- Add / Withdraw Money (Cash-In & Cash-Out) ----------

        private void btnCashIn_Click(object sender, EventArgs e)
        {
            if (txtWalletID.Text == "")
            {
                DbHelper.ShowWarning("Please select a wallet from the table first.");
                return;
            }

            if (cmbAgent.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select an active agent.");
                return;
            }

            decimal amount;
            if (!decimal.TryParse(txtCashAmount.Text.Trim(), out amount) || amount <= 0)
            {
                DbHelper.ShowWarning("Please enter a valid Cash-In amount greater than 0.");
                txtCashAmount.Focus();
                return;
            }

            try
            {
                int walletId = Convert.ToInt32(txtWalletID.Text);
                DbHelper.RunProcedure("usp_CashIn",
                    DbHelper.Param("@ReceiverWalletID", walletId),
                    DbHelper.Param("@AgentID", Convert.ToInt32(cmbAgent.SelectedValue)),
                    DbHelper.Param("@Amount", amount),
                    DbHelper.Param("@Description", "Cash-in deposit via " + cmbAgent.Text));

                DbHelper.ShowSuccess("Rs " + amount.ToString("N2") + " added to Wallet #" + walletId + " successfully.");
                txtCashAmount.Clear();
                LoadWallets();
                RefreshSelectedWalletBalance(walletId);
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void btnCashOut_Click(object sender, EventArgs e)
        {
            if (txtWalletID.Text == "")
            {
                DbHelper.ShowWarning("Please select a wallet from the table first.");
                return;
            }

            if (cmbAgent.SelectedValue == null)
            {
                DbHelper.ShowWarning("Please select an active agent.");
                return;
            }

            decimal amount;
            if (!decimal.TryParse(txtCashAmount.Text.Trim(), out amount) || amount <= 0)
            {
                DbHelper.ShowWarning("Please enter a valid Cash-Out amount greater than 0.");
                txtCashAmount.Focus();
                return;
            }

            try
            {
                int walletId = Convert.ToInt32(txtWalletID.Text);
                DbHelper.RunProcedure("usp_CashOut",
                    DbHelper.Param("@SenderWalletID", walletId),
                    DbHelper.Param("@AgentID", Convert.ToInt32(cmbAgent.SelectedValue)),
                    DbHelper.Param("@Amount", amount),
                    DbHelper.Param("@Description", "Cash-out withdrawal via " + cmbAgent.Text));

                DbHelper.ShowSuccess("Rs " + amount.ToString("N2") + " withdrawn from Wallet #" + walletId + " successfully.");
                txtCashAmount.Clear();
                LoadWallets();
                RefreshSelectedWalletBalance(walletId);
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void RefreshSelectedWalletBalance(int walletId)
        {
            foreach (DataGridViewRow row in dgvWallets.Rows)
            {
                if (Convert.ToInt32(row.Cells["WalletID"].Value) == walletId)
                {
                    row.Selected = true;
                    txtBalance.Text = Convert.ToDecimal(row.Cells["Balance"].Value).ToString("0.00");
                    break;
                }
            }
        }

        // ---------- Search & Selection ----------

        private void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable table = DbHelper.GetData("usp_SearchWallets",
                    DbHelper.Param("@SearchText", txtSearch.Text.Trim()));

                ShowTable(table);

                if (table.Rows.Count == 0)
                {
                    MessageBox.Show("No matching wallets found.", "Search",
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
            LoadWallets();
        }

        private void dgvWallets_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
                return;

            DataGridViewRow row = dgvWallets.Rows[e.RowIndex];

            txtWalletID.Text = Convert.ToString(row.Cells["WalletID"].Value);
            cmbUser.SelectedValue = Convert.ToInt32(row.Cells["UserID"].Value);
            cmbUser.Enabled = false;
            txtBalance.Text = Convert.ToDecimal(row.Cells["Balance"].Value).ToString("0.00");
            txtBalance.ReadOnly = true;
            cmbStatus.Text = Convert.ToString(row.Cells["Status"].Value);
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
