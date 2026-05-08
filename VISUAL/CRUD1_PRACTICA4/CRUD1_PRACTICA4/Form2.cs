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
    public partial class Form2 : Form
    {
        // Usamos la cadena de conexión que te funcionó en el ejemplo de consola
        string cadenaConexion = @"Server=DESKTOP-4UDF0OP\SQLEXPRESS; Database=BD_102566610; Integrated Security=True;";

        public Form2()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            // Usamos 'using' para que la conexión se cierre sola al terminar, igual que en tu ejemplo de consola
            using (SqlConnection conn = new SqlConnection(cadenaConexion))
            {
                try
                {
                    string sql = "INSERT INTO Participantes (Codigo, Nombres, Apellidos, Edad) " +
                                 "VALUES (@codigo, @nombre, @apellido, @edad)";

                    SqlCommand insert1 = new SqlCommand(sql, conn);

                    // Agregamos los parámetros de forma segura
                    insert1.Parameters.AddWithValue("@codigo", textcod2.Text);
                    insert1.Parameters.AddWithValue("@nombre", textnom2.Text);
                    insert1.Parameters.AddWithValue("@apellido", textapel2.Text);

                    // Validación simple para la edad (evita que el programa truene si no ponen un número)
                    int edad;
                    if (!int.TryParse(textedad2.Text, out edad))
                    {
                        MessageBox.Show("Por favor, ingresa una edad válida (número).");
                        return;
                    }
                    insert1.Parameters.AddWithValue("@edad", edad);

                    conn.Open(); // Abrimos la puerta del almacén
                    insert1.ExecuteNonQuery(); // Metemos los datos

                    MessageBox.Show("¡Registro guardado correctamente!");
                    LimpiarControles();
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Error al guardar: " + ex.Message);
                }
            }
        }
        private void LimpiarControles()
        {
            textcod2.Clear();
            textnom2.Clear();
            textapel2.Clear();
            textedad2.Clear();
            textcod2.Focus(); // Pone el cursor de nuevo en el primer campo
        }

        private void button2_Click(object sender, EventArgs e)
        {
        
        }

        private void button3_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form5 ventanaRegistro = new Form5();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }

        private void button4_Click(object sender, EventArgs e)
        {
            Application.Exit();
        }
    }
}
