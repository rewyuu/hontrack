using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace Hontrack_library
{
    public partial class BorrowBook : UserControl
    {
        public BorrowBook()
        {
            InitializeComponent();
            Status.DropDownStyle  = ComboBoxStyle.DropDownList;
        }

        private void IDTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void NameTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void ContactTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void BookTitleTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void BIssueTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void AuthotTextBox_TextChanged(object sender, EventArgs e)
        {

        }

        private void Status_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        private void ClearBtn_Click(object sender, EventArgs e)
        {
            IDTextBox.Clear();
            NameTextBox.Clear();    
            ContactTextBox.Clear();
            BookTitleTextBox.Clear();
            BIssueTextBox.Clear();
            AuthotTextBox.Clear();
            Status.SelectedIndex = -1;
        }
    }
}
