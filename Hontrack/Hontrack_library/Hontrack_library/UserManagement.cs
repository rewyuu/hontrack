using System;
using System.Windows.Forms;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text.RegularExpressions;

namespace Hontrack_library
{
    public partial class UserManagement : UserControl
    {
        SqlConnection connect = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\larsp\OneDrive\Documents\library.mdf;Integrated Security=True;Connect Timeout=30");

        public UserManagement()
        {
            InitializeComponent();
            displayEmployeeData();  // Load data when the form is first shown
            addEmployee_UT.DropDownStyle = ComboBoxStyle.DropDownList;
        }

        public void displayEmployeeData()
        {
            EmployeeData employeeData = new EmployeeData();
            List<EmployeeData> listdata = employeeData.employeelistdata();
            dataGridView1.DataSource = listdata;
        }

        // Password validation method
        private bool ValidatePassword(string password)
        {
            string pattern = @"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+[\]{};:'"",<>\./?\\|]).{8,}$";
            Regex regex = new Regex(pattern);
            return regex.IsMatch(password);
        }

        private bool ValidateUsername(string username)
        {
            if (username.Contains(" "))
            {
                MessageBox.Show("Username cannot contain spaces. Please enter a valid username.", "Username Validation", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return false;
            }
            return true;
        }

        private void AddBtn_Click(object sender, EventArgs e)
        {
            // Check if any of the fields are empty
            if (addEmployee_id.Text == "" ||
                addEmployee_FN.Text == "" ||
                addEmployee_UN.Text == "" ||
                addEmployee_Pass.Text == "" ||
                addEmployee_UT.Text == "")
            {
                MessageBox.Show("Please fill all blank fields", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else
            {
                // Validate username (no spaces)
                if (!ValidateUsername(addEmployee_UN.Text.Trim()))
                {
                    return; // Exit method if username is invalid
                }

                // Validate password strength
                if (!ValidatePassword(addEmployee_Pass.Text.Trim()))
                {
                    MessageBox.Show("Password must be at least 8 characters long and include at least one number, one special character, and one uppercase letter.", "Password Validation", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

                if (connect.State == ConnectionState.Closed)
                {
                    try
                    {
                        connect.Open();

                        // Check if the employee_id already exists
                        string checkEMID = "SELECT COUNT(*) FROM employee WHERE employee_id = @emID AND delete_date IS  NULL";
                        using (SqlCommand checkEm = new SqlCommand(checkEMID, connect))
                        {
                            checkEm.Parameters.AddWithValue("@emID", addEmployee_id.Text.Trim());
                            int count = (int)checkEm.ExecuteScalar();
                            if (count >= 1)
                            {
                                MessageBox.Show(addEmployee_id.Text.Trim() + " is already taken", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                return;
                            }
                        }

                        // Check if the username already exists
                        string checkUsername = "SELECT COUNT(*) FROM employee WHERE username = @username";
                        using (SqlCommand checkUser = new SqlCommand(checkUsername, connect))
                        {
                            checkUser.Parameters.AddWithValue("@username", addEmployee_UN.Text.Trim());
                            int countUser = (int)checkUser.ExecuteScalar();
                            if (countUser >= 1)
                            {
                                MessageBox.Show(addEmployee_UN.Text.Trim() + " is already taken", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                return;
                            }
                        }

                        // Check if the fullname already exists
                        string checkFullname = "SELECT COUNT(*) FROM employee WHERE fullname = @fullname";
                        using (SqlCommand checkName = new SqlCommand(checkFullname, connect))
                        {
                            checkName.Parameters.AddWithValue("@fullname", addEmployee_FN.Text.Trim());
                            int countName = (int)checkName.ExecuteScalar();
                            if (countName >= 1)
                            {
                                MessageBox.Show(addEmployee_FN.Text.Trim() + " is already taken", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                                return;
                            }
                        }

                        // If all checks pass, insert the new employee record
                        string insertData = "INSERT INTO employee " +
                                            "(employee_id, fullname, username, password, usertype, insert_date) " +
                                            "VALUES (@employeeID, @fullname, @username, @password, @usertype, @insertDate)";

                        using (SqlCommand cmd = new SqlCommand(insertData, connect))
                        {
                            cmd.Parameters.AddWithValue("@employeeID", addEmployee_id.Text.Trim());
                            cmd.Parameters.AddWithValue("@fullname", addEmployee_FN.Text.Trim());
                            cmd.Parameters.AddWithValue("@username", addEmployee_UN.Text.Trim());
                            cmd.Parameters.AddWithValue("@password", addEmployee_Pass.Text.Trim());
                            cmd.Parameters.AddWithValue("@usertype", addEmployee_UT.Text.Trim());
                            cmd.Parameters.AddWithValue("@insertDate", DateTime.Now);

                            cmd.ExecuteNonQuery();
                            MessageBox.Show("Added Successfully!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                        }

                        // Refresh the DataGridView to show the new employee data
                        displayEmployeeData();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show("Error: " + ex.Message + "\nStack Trace: " + ex.StackTrace, "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    }
                    finally
                    {
                        connect.Close();
                    }
                }
            }
        }


        private void UpdateBtn_Click(object sender, EventArgs e)
        {
            if (addEmployee_id.Text == "" || addEmployee_FN.Text == "" || addEmployee_UN.Text == "" ||
                addEmployee_Pass.Text == "" || addEmployee_UT.Text == "")
            {
                MessageBox.Show("Please fill all blank fields", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else
            {
                DialogResult check = MessageBox.Show("Are you sure you want to UPDATE Employee ID: " + addEmployee_id.Text.Trim() + "?", "Confirmation Message", MessageBoxButtons.YesNo, MessageBoxIcon.Information);
                if (check == DialogResult.Yes)
                {
                    try
                    {
                        connect.Open();
                        string updatedata = "UPDATE employee SET delete_date = @deleteDate "+
                            "WHERE employee_id = @employeeID";

                        using (SqlCommand cmd = new SqlCommand(updatedata, connect))
                        {
                            cmd.Parameters.AddWithValue("@fullname", addEmployee_FN.Text.Trim());
                            cmd.Parameters.AddWithValue("@username", addEmployee_UN.Text.Trim());
                            cmd.Parameters.AddWithValue("@password", addEmployee_Pass.Text.Trim());
                            cmd.Parameters.AddWithValue("@employeeID", addEmployee_id.Text.Trim());

                            cmd.ExecuteNonQuery();
                            MessageBox.Show("Update Successfully!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                        }
                        displayEmployeeData();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show("Error: " + ex.Message + "\nStack Trace: " + ex.StackTrace, "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    }
                    finally
                    {
                        connect.Close();
                    }
                }
                else
                {
                    MessageBox.Show("Update canceled.", "Information", MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
            }
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex >= 0)
            {
                DataGridViewRow row = dataGridView1.Rows[e.RowIndex];
                addEmployee_id.Text = row.Cells[1].Value.ToString();
                addEmployee_FN.Text = row.Cells[2].Value.ToString();
                addEmployee_UN.Text = row.Cells[3].Value.ToString();
                addEmployee_Pass.Text = row.Cells[4].Value.ToString();
                addEmployee_UT.Text = row.Cells[5].Value.ToString();
            }
        }

        private void RemoveBtn_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(addEmployee_id.Text))
            {
                MessageBox.Show("Please select an employee to delete", "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            else
            {
                DialogResult check = MessageBox.Show("Are you sure you want to delete Employee ID: " + addEmployee_id.Text.Trim() + "?", "Confirmation Message", MessageBoxButtons.YesNo, MessageBoxIcon.Information);
                if (check == DialogResult.Yes)
                {
                    try
                    {
                        connect.Open();
                        // Delete the employee record from the database
                        string deleteQuery = "DELETE FROM employee WHERE employee_id = @employeeID";

                        using (SqlCommand cmd = new SqlCommand(deleteQuery, connect))
                        {
                            cmd.Parameters.AddWithValue("@employeeID", addEmployee_id.Text.Trim());

                            cmd.ExecuteNonQuery();
                            MessageBox.Show("Deleted Successfully!", "Information Message", MessageBoxButtons.OK, MessageBoxIcon.Information);
                        }
                        displayEmployeeData();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show("Error: " + ex.Message + "\nStack Trace: " + ex.StackTrace, "Error Message", MessageBoxButtons.OK, MessageBoxIcon.Error);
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
