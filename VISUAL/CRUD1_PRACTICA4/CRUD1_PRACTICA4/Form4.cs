using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace CRUD1_PRACTICA4
{
    public partial class Form4 : Form
    {
        string cadena = @"Server=DESKTOP-4UDF0OP\SQLEXPRESS; Database=BD_102566610; Integrated Security=True;";
        public Form4()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                string sql = "SELECT * FROM Materia WHERE CodigoMateria = @cod";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", txtCodMat.Text);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtNomMat.Text = dr["NombreMateria"].ToString();
                    txtUV.Value = Convert.ToDecimal(dr["UV"]); // Cargamos valor al NumericUpDown
                    txtPre.Text = dr["Prerequisitos"].ToString();
                }
                else { MessageBox.Show("Materia no encontrada."); }
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                string sql = "INSERT INTO Materia VALUES (@cod, @nom, @uv, @pre)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", txtCodMat.Text);
                cmd.Parameters.AddWithValue("@nom", txtNomMat.Text);
                cmd.Parameters.AddWithValue("@uv", txtUV.Value); // txtUV es el NumericUpDown
                cmd.Parameters.AddWithValue("@pre", txtPre.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                MessageBox.Show("Materia registrada.");
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                string sql = "UPDATE Materia SET NombreMateria=@nom, UV=@uv, Prerequisitos=@pre WHERE CodigoMateria=@cod";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", txtCodMat.Text);
                cmd.Parameters.AddWithValue("@nom", txtNomMat.Text);
                cmd.Parameters.AddWithValue("@uv", txtUV.Value);
                cmd.Parameters.AddWithValue("@pre", txtPre.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                MessageBox.Show("Materia actualizada.");
            }
        }

        private void button4_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                string sql = "DELETE FROM Materia WHERE CodigoMateria=@cod";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", txtCodMat.Text);
                conn.Open();
                cmd.ExecuteNonQuery();
                MessageBox.Show("Materia eliminada.");
            }
        }

        private void button6_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }

        private void button5_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form5 ventanaRegistro = new Form5();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }
    }
}
