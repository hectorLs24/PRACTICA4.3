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
    public partial class Form3 : Form
    {
        // Tu cadena de conexión probada
        string cadena = @"Server=DESKTOP-4UDF0OP\SQLEXPRESS; Database=BD_102566610; Integrated Security=True;";

        public Form3()
        {
            InitializeComponent();
        }

        private void btnBuscar_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                string sql = "SELECT * FROM Alumno WHERE CodigoAlumno = @cod";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtNom1.Text = dr["PrimerNombre"].ToString();
                    txtNom2.Text = dr["SegundoNombre"].ToString();
                    txtApe1.Text = dr["PrimerApellido"].ToString();
                    txtApe2.Text = dr["SegundoApellido"].ToString();
                    txtEdad.Text = dr["Edad"].ToString();
                    txtDir.Text = dr["Direccion"].ToString();
                }
                else { MessageBox.Show("Alumno no encontrado."); }
            }
        }

        private void btnGuardar_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                try
                {
                    string sql = "INSERT INTO Alumno (CodigoAlumno, PrimerNombre, SegundoNombre, PrimerApellido, SegundoApellido, Edad, Direccion) " +
                                 "VALUES (@cod, @n1, @n2, @a1, @a2, @edad, @dir)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);
                    cmd.Parameters.AddWithValue("@n1", txtNom1.Text);
                    cmd.Parameters.AddWithValue("@n2", txtNom2.Text);
                    cmd.Parameters.AddWithValue("@a1", txtApe1.Text);
                    cmd.Parameters.AddWithValue("@a2", txtApe2.Text);
                    cmd.Parameters.AddWithValue("@edad", int.Parse(txtEdad.Text));
                    cmd.Parameters.AddWithValue("@dir", txtDir.Text);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Alumno guardado con éxito.");
                    Limpiar();
                }
                catch (Exception ex) { MessageBox.Show("Error al guardar: " + ex.Message); }
            }
        }

        private void btnModificar_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cadena))
            {
                try
                {
                    string sql = "UPDATE Alumno SET PrimerNombre=@n1, SegundoNombre=@n2, PrimerApellido=@a1, SegundoApellido=@a2, Edad=@edad, Direccion=@dir WHERE CodigoAlumno=@cod";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);
                    cmd.Parameters.AddWithValue("@n1", txtNom1.Text);
                    cmd.Parameters.AddWithValue("@n2", txtNom2.Text);
                    cmd.Parameters.AddWithValue("@a1", txtApe1.Text);
                    cmd.Parameters.AddWithValue("@a2", txtApe2.Text);
                    cmd.Parameters.AddWithValue("@edad", int.Parse(txtEdad.Text));
                    cmd.Parameters.AddWithValue("@dir", txtDir.Text);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Registro actualizado correctamente.");
                }
                catch (Exception ex) { MessageBox.Show("Error: " + ex.Message); }
            }
        }

        private void btnEliminar_Click(object sender, EventArgs e)
        {
            if (MessageBox.Show("¿Desea eliminar este alumno?", "Confirmar", MessageBoxButtons.YesNo) == DialogResult.Yes)
            {
                using (SqlConnection conn = new SqlConnection(cadena))
                {
                    string sql = "DELETE FROM Alumno WHERE CodigoAlumno = @cod";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@cod", txtCodigo.Text);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Alumno eliminado.");
                    Limpiar();
                }
            }
        }
        private void Limpiar()
        {
            foreach (Control c in this.Controls) if (c is TextBox) c.Text = "";
            txtCodigo.Focus();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form4 ventanaRegistro = new Form4();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }
    }
}
