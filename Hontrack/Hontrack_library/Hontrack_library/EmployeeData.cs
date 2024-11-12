using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using System.Data.SqlClient;


namespace Hontrack_library
{
    internal class EmployeeData
    {
        public int ID { set; get; }
        public string EmployeeID { set; get; }
        public string Name { set; get; }

        public string username { set; get; }
        public string password { set; get; }
        public string usertype { set; get; }


        SqlConnection connect = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\larsp\OneDrive\Documents\library.mdf;Integrated Security=True;Connect Timeout=30");


        public List<EmployeeData> employeelistdata()
        { 
            List<EmployeeData> listdata = new List<EmployeeData>();

            if (connect.State != ConnectionState.Open) 
            {
                try
                {
                    connect.Open();
                    string selectData = "SELECT * FROM employee WHERE delete_date IS NULL";

                    using (SqlCommand cmd = new SqlCommand(selectData, connect)) 
                    {
                        SqlDataReader reader = cmd.ExecuteReader();
                        while (reader.Read())
                        {
                            EmployeeData ed =  new EmployeeData();
                            ed.ID = (int)reader["id"];
                            ed.EmployeeID = reader["employee_id"].ToString();
                            ed.Name = reader["fullname"].ToString();
                            ed.username = reader["username"].ToString();
                            ed.password = reader["password"].ToString();
                            ed.usertype = reader["usertype"].ToString();

                            listdata.Add(ed);
                        }
                    }


                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error" + ex.Message);
                }
                finally
                { 
                    connect.Close();
                }
            }return listdata;

        }



    }
}
