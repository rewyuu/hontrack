using System;
using System.Windows.Forms;
using System.Data;
using System.Data.SqlClient;

namespace Hontrack_library
{
    public partial class LoginForm : Form
    {
        SqlConnection connect = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\larsp\OneDrive\Documents\library.mdf;Integrated Security=True;Connect Timeout=30");

        public LoginForm()
        {
            InitializeComponent();
            PasswordInput.PasswordChar = '*';  // Mask the password input
        }

        // Handle the Enter key to simulate the login button click
        protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
        {
            if (keyData == Keys.Enter)
            {
                button1_Click(this, EventArgs.Empty); // Trigger the login button click event
                return true; // Mark the key press as handled
            }
            return base.ProcessCmdKey(ref msg, keyData);
        }

        // Close the application when the label (close button) is clicked
        private void label1_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }

        // Toggle password visibility when the checkbox is checked/unchecked
        private void checkBox2_CheckedChanged(object sender, EventArgs e)
        {
            PasswordInput.PasswordChar = showpass.Checked ? '\0' : '*';  // Toggle between '*' and actual text
        }

        // Handle the login button click event
        private void button1_Click(object sender, EventArgs e)
        {
            // Check if the username or password field is empty
            if (string.IsNullOrWhiteSpace(UsernameInput.Text) || string.IsNullOrWhiteSpace(PasswordInput.Text))
            {
                MessageBox.Show("Please fill in the blank fields", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else
            {
                if (connect.State == ConnectionState.Closed)
                {
                    try
                    {
                        connect.Open();

                        // SQL query to verify the username and password
                        string selectData = "SELECT * FROM employee WHERE username = @username AND password = @password COLLATE Latin1_General_BIN";
                        using (SqlCommand cmd = new SqlCommand(selectData, connect))
                        {
                            cmd.Parameters.AddWithValue("@username", UsernameInput.Text.Trim());
                            cmd.Parameters.AddWithValue("@password", PasswordInput.Text.Trim());

                            SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                            DataTable Table = new DataTable();
                            adapter.Fill(Table); // Fill the DataTable with the query result

                            // Check if a matching record was found
                            if (Table.Rows.Count >= 1)
                            {
                                // Get the usertype from the database
                                string userType = Table.Rows[0]["usertype"].ToString().Trim();

                                // Redirect based on the usertype
                                if (userType == "Administrator")
                                {
                                    MessageBox.Show("Login successfully as Admin!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                                   Dashboard dashboard = new Dashboard();  
                                    dashboard.Show();
                                    this.Hide();  // Hide the login form
                                }
                                else if (userType == "Employee")
                                {
                                    MessageBox.Show("Login successfully as Employee!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                                    EmDashboard emd = new EmDashboard();  //  DashboardEmployee is the form for the employee dashboard
                                    emd.Show();
                                    this.Hide();  // Hide the login form
                                }
                                else
                                {
                                    MessageBox.Show("Unknown user type", "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                }
                            }
                            else
                            {
                                MessageBox.Show("Incorrect Username or Password, please try again!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show("Error: " + ex, "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    }
                    finally
                    {
                        connect.Close();
                    }
                }
            }
        }
    }
}
