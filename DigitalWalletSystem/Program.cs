using System;
using System.Windows.Forms;

namespace DigitalWalletSystem
{
    internal static class Program
    {
        [STAThread]
        static void Main()
        {
            ApplicationConfiguration.Initialize();

            // The application starts with the Login screen
            Application.Run(new frmLogin());
        }
    }
}
