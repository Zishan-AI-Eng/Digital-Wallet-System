using System.Data;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;

namespace DigitalWalletSystem
{
    // ---------------------------------------------------------------
    //  DbHelper: all forms use this class to talk to SQL Server.
    //  The connection string is written only here (one place).
    // ---------------------------------------------------------------
    public static class DbHelper
    {
        // If your SQL Server name is different, change "localhost" below.
        // Examples:  .\SQLEXPRESS     or     DESKTOP-ABC123
        private static string connectionString =
            "Server=localhost;Database=DigitalWalletDB;Integrated Security=True;TrustServerCertificate=True;";

        // Runs a stored procedure that returns rows (View / Search) and gives a DataTable
        public static DataTable GetData(string procedureName, params SqlParameter[] parameters)
        {
            DataTable table = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(procedureName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddRange(parameters);

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                adapter.Fill(table);
            }

            return table;
        }

        // Runs a stored procedure that does not return rows (Insert / Update / Delete)
        public static void RunProcedure(string procedureName, params SqlParameter[] parameters)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(procedureName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddRange(parameters);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        // Makes a parameter. An empty value is sent to SQL Server as NULL.
        public static SqlParameter Param(string name, object value)
        {
            if (value == null)
                return new SqlParameter(name, System.DBNull.Value);

            return new SqlParameter(name, value);
        }

        // ---------- Message boxes (used by all forms) ----------
        public static void ShowError(System.Exception ex)
        {
            MessageBox.Show(ex.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }

        public static void ShowSuccess(string message)
        {
            MessageBox.Show(message, "Success", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }

        public static void ShowWarning(string message)
        {
            MessageBox.Show(message, "Warning", MessageBoxButtons.OK, MessageBoxIcon.Warning);
        }
    }

    // ---------------------------------------------------------------
    //  Session: remembers who is logged in
    // ---------------------------------------------------------------
    public static class Session
    {
        public static int UserID = 0;
        public static string FullName = "";
        public static string Role = "";
    }
}
