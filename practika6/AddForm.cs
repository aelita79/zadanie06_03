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
    public partial class AddForm : Form
    {
        public AddForm()
        {
            InitializeComponent();
            LoadComboBoxes();
        }
        private void LoadComboBoxes()
        {
            DB db = DB.getInstance();
            LoadComboBox(comboBoxType, "SELECT idorgTechType, name FROM orgTechType ORDER BY name", db);
            LoadComboBox(comboBoxProblem, "SELECT idproblemDescryption, name FROM problemDescryption ORDER BY name", db);
            LoadComboBox(comboBoxStatus, "SELECT idrequestStatus, name FROM requestStatus ORDER BY name", db);
            LoadComboBox(comboBoxMaster, "SELECT idInputDataUsers, fio FROM InputDataUsers WHERE typeID = 2 ORDER BY fio", db);
            LoadComboBox(comboBoxClient, "SELECT idInputDataUsers, fio FROM InputDataUsers WHERE typeID = 4 ORDER BY fio", db);
        }

        private void LoadComboBox(ComboBox cb, string query, DB db)
        {
            MySqlDataAdapter adapter = new MySqlDataAdapter(query, db.getConnection());
            DataTable dt = new DataTable();
            adapter.Fill(dt);

            cb.DataSource = dt;

            if (query.Contains("InputDataUsers"))
                cb.DisplayMember = "fio";
            else
                cb.DisplayMember = "name";

            cb.ValueMember = dt.Columns[0].ColumnName;
            cb.SelectedIndex = -1;
        }



        private void button1_Click(object sender, EventArgs e)
        {
            if (comboBoxType.SelectedValue == null || comboBoxProblem.SelectedValue == null ||
               comboBoxStatus.SelectedValue == null || comboBoxMaster.SelectedValue == null ||
               comboBoxClient.SelectedValue == null || string.IsNullOrWhiteSpace(textBoxModel.Text))
            {
                MessageBox.Show("Заполните все обязательные поля!", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            string query = @"INSERT INTO imputDataRequests 
                            (startDate, orgTechTypeID, orgTechModel, problemDescryptionID, 
                             requestStatusID, completionDate, repairParts, masterID, clientID)
                             VALUES 
                            (@startDate, @orgTechTypeID, @orgTechModel, @problemDescryptionID, 
                             @requestStatusID, @completionDate, @repairParts, @masterID, @clientID)";

            DB db = DB.getInstance();

            try
            {
                db.OpenConnection();
                MySqlCommand command = new MySqlCommand(query, db.getConnection());


                command.Parameters.AddWithValue("@startDate", dateTimePickerStart.Value.Date);
                command.Parameters.AddWithValue("@orgTechTypeID", comboBoxType.SelectedValue);
                command.Parameters.AddWithValue("@orgTechModel", textBoxModel.Text.Trim());
                command.Parameters.AddWithValue("@problemDescryptionID", comboBoxProblem.SelectedValue);
                command.Parameters.AddWithValue("@requestStatusID", comboBoxStatus.SelectedValue);


                if (dateTimePickerCompletion.Checked)
                    command.Parameters.AddWithValue("@completionDate", dateTimePickerCompletion.Value.Date);
                else
                    command.Parameters.AddWithValue("@completionDate", DBNull.Value);


                if (string.IsNullOrWhiteSpace(textBoxParts.Text))
                    command.Parameters.AddWithValue("@repairParts", DBNull.Value);
                else
                    command.Parameters.AddWithValue("@repairParts", textBoxParts.Text.Trim());

                command.Parameters.AddWithValue("@masterID", comboBoxMaster.SelectedValue);
                command.Parameters.AddWithValue("@clientID", comboBoxClient.SelectedValue);

                command.ExecuteNonQuery();

                this.DialogResult = DialogResult.OK;
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при сохранении: " + ex.Message, "Ошибка БД", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            finally
            {
                db.CloseConnection();
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            this.DialogResult = DialogResult.Cancel;
            this.Close();
        }
    }
}
