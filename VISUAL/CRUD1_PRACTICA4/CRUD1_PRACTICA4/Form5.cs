using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace CRUD1_PRACTICA4
{
    public partial class Form5 : Form
    {
        public Form5()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form1 ventanaRegistro = new Form1();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            // Creamos la "variable" del segundo formulario
            Form3 ventanaRegistro = new Form3();

            // Lo mostramos en pantalla
            ventanaRegistro.Show();

            // Ocultamos el formulario actual (el de búsqueda)
            this.Hide();
        }
    }
}
