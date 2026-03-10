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
    public partial class AdminForm : Form
    {
        public AdminForm()
        {
            InitializeComponent();
            LoadRequestsData();
        }
        private void LoadRequestsData()
        {
            string query = @"SELECT 
                idr.idimputDataRequests,
                idr.startDate,
                ott.name,
                idr.orgTechModel,
                pd.name,
                rs.name,
                idr.completionDate,
                idr.repairParts,
                mu.fio,
                cu.fio
            FROM imputDataRequests idr
            LEFT JOIN orgTechType ott ON idr.orgTechTypeID = ott.idorgTechType
            LEFT JOIN problemDescryption pd ON idr.problemDescryptionID = pd.idproblemDescryption
            LEFT JOIN requestStatus rs ON idr.requestStatusID = rs.idrequestStatus
            LEFT JOIN InputDataUsers mu ON idr.masterID = mu.idInputDataUsers
            LEFT JOIN InputDataUsers cu ON idr.clientID = cu.idInputDataUsers
            ORDER BY idr.idimputDataRequests DESC";

            DB db = DB.getInstance();
            MySqlDataAdapter adapter = new MySqlDataAdapter(query, db.getConnection());
            DataTable dt = new DataTable();
            adapter.Fill(dt);

            dataGridView1.DataSource = dt;
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dataGridView1.ReadOnly = true;


        }

        private void button1_Click(object sender, EventArgs e)
        {
            AddForm addForm = new AddForm();

            if (addForm.ShowDialog() == DialogResult.OK)
            {
                LoadRequestsData();
                MessageBox.Show("Все готово", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            if (dataGridView1.SelectedRows.Count == 0)
            {
                MessageBox.Show("Выбери строку для редактирования", "Внимание",
                    MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            int idRequest = Convert.ToInt32(dataGridView1.SelectedRows[0].Cells[0].Value);

            EditForm editForm = new EditForm(idRequest);

            if (editForm.ShowDialog() == DialogResult.OK)
            {
                LoadRequestsData();
                MessageBox.Show("Все готово", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {
            if (dataGridView1.SelectedRows.Count == 0)
            {
                MessageBox.Show("Выбери строку для удаления", "Внимание",
                    MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }
            int idRequest = Convert.ToInt32(dataGridView1.SelectedRows[0].Cells[0].Value);

            DialogResult result = MessageBox.Show(
                "Удалить эту заявку?",
                "Подтверждение",
                MessageBoxButtons.YesNo,
                MessageBoxIcon.Question);

            if (result == DialogResult.Yes)
            {
                DeleteRequest(idRequest);
            }
        }
        private void DeleteRequest(int idRequest)
        {
            string query = "DELETE FROM imputDataRequests WHERE idimputDataRequests = @id";

            DB db = DB.getInstance();

            try
            {
                db.OpenConnection();
                MySqlCommand command = new MySqlCommand(query, db.getConnection());
                command.Parameters.AddWithValue("@id", idRequest);

                int rowsAffected = command.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    LoadRequestsData();
                    MessageBox.Show($"Заявка успешно удалена!", "Успех",
                        MessageBoxButtons.OK);
                }
                else
                {
                    MessageBox.Show("Не удалось удалить заявку. Возможно, она уже была удалена.",
                        "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при удалении: " + ex.Message, "Ошибка БД",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            finally
            {
                db.CloseConnection();
            }
        }
    }
}
