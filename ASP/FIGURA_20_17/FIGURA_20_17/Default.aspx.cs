using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FIGURA_20_17
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Esto simula que el usuario eligió una categoría previamente
                Session["intCategoryID"] = 1;
            }
        }
    }
}