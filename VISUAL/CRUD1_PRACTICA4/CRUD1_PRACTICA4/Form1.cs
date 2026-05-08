using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace CRUD1_PRACTICA4
{
 
    public partial class Form1 : Form
    {
        // Usamos la cadena de conexión del ejemplo de consola que te funcionó
        // Ajusta el nombre de la base de datos si es necesario (BD_6931953 o ControlAlumno6931953)
        string cadenaConexion = @"Server=DESKTOP-4UDF0OP\SQLEXPRESS; Database=BD_102566610; Integrated Security=True;";

        public Form1()
        {
            InitializeComponent();
        }
     
        private void buscar1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadenaConexion))
            {
                string query = "SELECT Nombres, Apellidos, Edad FROM Participantes WHERE Codigo = @codigo";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@codigo", textcod1.Text);

                try
                {
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        textnom1.Visible = true;
                        textapel1.Visible = true;
                        textedad1.Visible = true;
                        modificar1.Visible = true;

                        textnom1.Text = dr["Nombres"].ToString();
                        textapel1.Text = dr["Apellidos"].ToString();
                        textedad1.Text = dr["Edad"].ToString();
                    }
                    else
                    {
                        MessageBox.Show("No se encontró el registro.");
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Error al buscar: " + ex.Message);
                }
            }
        }

        private void modificar1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadenaConexion))
            {
                // Usamos parámetros como en el ejemplo de consola
                string updateQuery = "UPDATE Participantes SET Nombres=@nom, Apellidos=@ape, Edad=@edad WHERE Codigo=@cod";

                SqlCommand cmd = new SqlCommand(updateQuery, conn);
                cmd.Parameters.AddWithValue("@nom", textnom1.Text);
                cmd.Parameters.AddWithValue("@ape", textapel1.Text);
                cmd.Parameters.AddWithValue("@edad", textedad1.Text);
                cmd.Parameters.AddWithValue("@cod", textcod1.Text);

                try
                {
                    conn.Open();
                    int filasAfectadas = cmd.ExecuteNonQuery();

                    if (filasAfectadas > 0)
                    {
                        MessageBox.Show("REGISTRO ACTUALIZADO");
                        ResetFormulario();
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Error al actualizar: " + ex.Message);
                }
            }
        }
        private void ResetFormulario()
        {
            textcod1.Clear();
            textnom1.Clear();
            textapel1.Clear();
            textedad1.Clear();
            textnom1.Visible = false;
            textapel1.Visible = false;
            textedad1.Visible = false;
            modificar1.Visible = false;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form2 ventanaRegistro = new Form2();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }
    }
}

