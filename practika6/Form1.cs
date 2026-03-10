using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace practika6
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string login = textBox1.Text.Trim();
            string password = textBox2.Text;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                MessageBox.Show("Введите логин и пароль!");
                return;
            }

            var db = DB.getInstance();
            var connection = db.getConnection();

            string query = "SELECT typeID FROM InputDataUsers WHERE login = @login AND password = @password";

            using (var command = new MySqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@login", login);
                command.Parameters.AddWithValue("@password", password);

                object result = command.ExecuteScalar();

                if (result != null && int.TryParse(result.ToString(), out int roleId))
                {
                    switch (roleId)
                    {
                        case 1:
                            new AdminForm().Show();
                            break;
                        //case 2:
                        //    new MasterForm().Show();
                        //    break;
                        //case 3:
                        //    new OperatorForm().Show();
                        //    break;
                        //case 4:
                        //    new CostumerForm().Show();
                        //    break;
                        default:
                            MessageBox.Show("Неизвестная роль пользователя.");
                            return;
                    }
                    this.Hide();
                }
                else
                {
                    MessageBox.Show("Неверный логин или пароль! Попробуйте ещё раз.");
                }
            }
        }
    }
    
}
