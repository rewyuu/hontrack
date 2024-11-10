using System;
using System.Windows.Forms;

namespace Hontrack_library
{
    public partial class LoginForm : Form
    {
        static string UserName = "Admin";
        static string PassWord = "@admin123";

        public LoginForm()
        {
            InitializeComponent();
            PasswordInput.PasswordChar = '*';
        }

        protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
        {
            // Check if the Enter key is pressed
            if (keyData == Keys.Enter)
            {
                button1_Click(this, EventArgs.Empty); // Trigger the login button click event
                return true; // Mark the key press as handled
            }
            return base.ProcessCmdKey(ref msg, keyData);
        }

        private void label1_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }

        private void checkBox2_CheckedChanged(object sender, EventArgs e)
        {
            PasswordInput.PasswordChar = showpass.Checked ? '\0' : '*';
        }

        private void button1_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(UsernameInput.Text) || string.IsNullOrWhiteSpace(PasswordInput.Text))
            {
                MessageBox.Show("Please fill in the blank fields", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else if (UsernameInput.Text == UserName && PasswordInput.Text == PassWord)
            {
                Dashboard dashboard = new Dashboard();
                dashboard.Show();
                this.Close();
            }
            else
            {
                MessageBox.Show("Incorrect username or password, please try again", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}
