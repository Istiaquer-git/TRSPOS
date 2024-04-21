using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace PosSystem
{
    public class DBConnection
    {
        SqlConnection cn = new SqlConnection();
        SqlCommand cm = new SqlCommand();
        SqlDataReader dr;
        private double dailySales;
        private int productline;
        private int Stockonhand;
        private int craticalitems;
        private string con;

        public string MyConnection()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["POSDBConnection"]?.ConnectionString;
            
            // If connection string is not found in config, use a default or environment-based connection
            if (string.IsNullOrEmpty(connectionString))
            {
                string dbServer = Environment.GetEnvironmentVariable("POS_DB_SERVER") ?? "localhost";
                string dbName = Environment.GetEnvironmentVariable("POS_DB_NAME") ?? "POSDB";
                string dbUser = Environment.GetEnvironmentVariable("POS_DB_USER") ?? "sa";
                string dbPassword = Environment.GetEnvironmentVariable("POS_DB_PASSWORD") ?? "password";
                
                connectionString = $"Data Source={dbServer};Initial Catalog={dbName};User ID={dbUser};Password={dbPassword};";
            }
            
            return connectionString;
        }
        
        // Properties for dashboard statistics
        public double DailySales { get => dailySales; set => dailySales = value; }
        public int Productline { get => productline; set => productline = value; }
        public int StockOnHand { get => Stockonhand; set => Stockonhand = value; }
        public int CriticalItems { get => craticalitems; set => craticalitems = value; }
    }
}
