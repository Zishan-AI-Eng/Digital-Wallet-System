using System;
using System.Data;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    public partial class frmUsers : Form
    {
        public frmUsers()
        {
            InitializeComponent();
        }

        private void frmUsers_Load(object sender, EventArgs e)
        {
            cmbRole.SelectedIndex = 1;      // Customer
            cmbStatus.SelectedIndex = 0;    // Active
            LoadUsers();
        }

        // ---------- Helper methods ----------

        // Shows a table in the grid
        private void ShowTable(DataTable table)
        {
            dgvUsers.DataSource = table;

            if (dgvUsers.Columns.Contains("RegistrationDate"))
            {
                dgvUsers.Columns["RegistrationDate"].DefaultCellStyle.Format = "yyyy-MM-dd";
            }
        }

        // VIEW: loads all users
        private void LoadUsers()
        {
            try
            {
                ShowTable(DbHelper.GetData("usp_ViewUsers"));
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        private void ClearFields()
        {
            txtUserID.Clear();
            txtFullName.Clear();
            txtMobile.Clear();
            txtEmail.Clear();
            txtCNIC.Clear();
            txtPIN.Clear();
            cmbRole.SelectedIndex = 1;
            cmbStatus.SelectedIndex = 0;
            dgvUsers.ClearSelection();
            txtFullName.Focus();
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

        // Input validation (the stored procedure checks again on the database side)
        private bool InputsAreValid(bool pinRequired)
        {
            string name = txtFullName.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string email = txtEmail.Text.Trim();
            string cnic = txtCNIC.Text.Trim();
            string pin = txtPIN.Text.Trim();

            if (name == "" || mobile == "" || email == "" || cnic == "")
            {
                DbHelper.ShowWarning("Please fill Full Name, Mobile Number, Email and CNIC.");
                return false;
            }

            if (mobile.Length != 11 || !IsOnlyDigits(mobile) || !mobile.StartsWith("03"))
            {
                DbHelper.ShowWarning("Mobile number must be 11 digits and start with 03.");
                txtMobile.Focus();
                return false;
            }

            if (!email.Contains("@") || !email.Contains("."))
            {
                DbHelper.ShowWarning("Please enter a valid email address.");
                txtEmail.Focus();
                return false;
            }

            if (cnic.Length != 15 || cnic[5] != '-' || cnic[13] != '-' || !IsOnlyDigits(cnic.Replace("-", "")))
            {
                DbHelper.ShowWarning("CNIC must be in this format: 12345-1234567-1");
                txtCNIC.Focus();
                return false;
            }

            if (pinRequired && pin == "")
            {
                DbHelper.ShowWarning("Please enter a 4 digit PIN.");
                txtPIN.Focus();
                return false;
            }

            if (pin != "" && (pin.Length != 4 || !IsOnlyDigits(pin)))
            {
                DbHelper.ShowWarning("PIN must be exactly 4 digits.");
                txtPIN.Focus();
                return false;
            }

            return true;
        }

        // ---------- Buttons ----------

        // INSERT
        private void btnAdd_Click(object sender, EventArgs e)
        {
            if (!InputsAreValid(true))
                return;

            try
            {
                DbHelper.RunProcedure("usp_InsertUser",
                    DbHelper.Param("@FullName", txtFullName.Text.Trim()),
                    DbHelper.Param("@MobileNumber", txtMobile.Text.Trim()),
                    DbHelper.Param("@Email", txtEmail.Text.Trim()),
                    DbHelper.Param("@CNIC", txtCNIC.Text.Trim()),
                    DbHelper.Param("@PIN", txtPIN.Text.Trim()),
                    DbHelper.Param("@Role", cmbRole.Text),
                    DbHelper.Param("@Status", cmbStatus.Text));

                DbHelper.ShowSuccess("User added successfully.");
                LoadUsers();
                ClearFields();
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        // UPDATE
        private void btnUpdate_Click(object sender, EventArgs e)
        {
            if (txtUserID.Text == "")
            {
                DbHelper.ShowWarning("Please click a user in the table first.");
                return;
            }

            if (!InputsAreValid(false))
                return;

            try
            {
                string pin = txtPIN.Text.Trim();

                DbHelper.RunProcedure("usp_UpdateUser",
                    DbHelper.Param("@UserID", Convert.ToInt32(txtUserID.Text)),
                    DbHelper.Param("@FullName", txtFullName.Text.Trim()),
                    DbHelper.Param("@MobileNumber", txtMobile.Text.Trim()),
                    DbHelper.Param("@Email", txtEmail.Text.Trim()),
                    DbHelper.Param("@CNIC", txtCNIC.Text.Trim()),
                    DbHelper.Param("@PIN", pin == "" ? null : pin),
                    DbHelper.Param("@Role", cmbRole.Text),
                    DbHelper.Param("@Status", cmbStatus.Text));

                DbHelper.ShowSuccess("User updated successfully.");
                LoadUsers();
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
            if (txtUserID.Text == "")
            {
                DbHelper.ShowWarning("Please click a user in the table first.");
                return;
            }

            DialogResult answer = MessageBox.Show(
                "Are you sure you want to delete " + txtFullName.Text + "?",
                "Confirm delete", MessageBoxButtons.YesNo, MessageBoxIcon.Question);

            if (answer != DialogResult.Yes)
                return;

            try
            {
                DbHelper.RunProcedure("usp_DeleteUser",
                    DbHelper.Param("@UserID", Convert.ToInt32(txtUserID.Text)));

                DbHelper.ShowSuccess("User deleted successfully.");
                LoadUsers();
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

        // SEARCH
        private void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable table = DbHelper.GetData("usp_SearchUsers",
                    DbHelper.Param("@SearchText", txtSearch.Text.Trim()));

                ShowTable(table);

                if (table.Rows.Count == 0)
                {
                    MessageBox.Show("No matching users found.", "Search",
                        MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
            }
            catch (Exception ex)
            {
                DbHelper.ShowError(ex);
            }
        }

        // Pressing Enter in the search box also searches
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
            LoadUsers();
        }

        // Clicking a row in the table fills the boxes on the left
        private void dgvUsers_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
                return;

            DataGridViewRow row = dgvUsers.Rows[e.RowIndex];

            txtUserID.Text = Convert.ToString(row.Cells["UserID"].Value);
            txtFullName.Text = Convert.ToString(row.Cells["FullName"].Value);
            txtMobile.Text = Convert.ToString(row.Cells["MobileNumber"].Value);
            txtEmail.Text = Convert.ToString(row.Cells["Email"].Value);
            txtCNIC.Text = Convert.ToString(row.Cells["CNIC"].Value);
            cmbRole.Text = Convert.ToString(row.Cells["Role"].Value);
            cmbStatus.Text = Convert.ToString(row.Cells["Status"].Value);
            txtPIN.Clear();
        }

        private void btnClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
