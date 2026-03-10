using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace practika6
{
    internal class DB
    {
        private static DB instance = null;
        MySqlConnection connection = new MySqlConnection("server = cfif31.ru; port = 3306; username = ISPr25-21_ZhabolbaevaAK; password = ISPr25-21_ZhabolbaevaAK; database = ISPr25-21_ZhabolbaevaAK_prak5;SslMode=none");
        static public MySqlDataAdapter adapter;
        static MySqlConnection myconnect;
        static public MySqlCommand command;


        public DB() { }
        public static DB getInstance()
        {
            if (instance != null)
                return instance;
            else
            {
                instance = new DB();
                instance.OpenConnection();
                return instance;
            }
        }


        public void OpenConnection()
        {
            if (connection.State == System.Data.ConnectionState.Closed) connection.Open();
        }
        public void CloseConnection()
        {
            if (connection.State != System.Data.ConnectionState.Open) connection.Close();
        }


        public MySqlConnection getConnection()
        {
            return connection;
        }
    }
}
