<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Guía SportsPlay - hetor</title>
    <script runat="server">
        // Esta lógica reemplaza al archivo .cs para evitar el error de herencia
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Inicializamos la sesión para el ejercicio 4
                Session["intCategoryID"] = 1; 
            }
        }
    </script>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f0f2f5; padding: 20px; }
        .container { max-width: 800px; margin: auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .exercise-box { border: 1px solid #ddd; padding: 15px; margin-bottom: 20px; border-radius: 5px; background: #fafafa; }
        h2 { color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 5px; font-size: 1.1em; }
        .list-style { width: 100%; border: 1px solid #ccc; border-radius: 4px; padding: 5px; }
        .btn { background: #f60c49; color: white; border: none; padding: 5px 15px; border-radius: 3px; cursor: pointer; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1 style="text-align:center; color:#f60c49;">SportsPlay GUIA ASPX</h1>

            <!-- FIGURA 1: LLENADO SIMPLE -->
            <div class="exercise-box">
                <h2>FIGURA 20-17</h2>
                <asp:ListBox ID="lstGeneral" runat="server" DataSourceID="srcGeneral" 
                    DataTextField="Product" DataValueField="ProductID" CssClass="list-style" Height="80px"></asp:ListBox>
            </div>

            <!-- FIGURA 2: FILTRO POR DROPDOWNLIST -->
            <div class="exercise-box">
                <h2>FIGURA 20-18</h2>
                <label>Categoría:</label>
                <asp:DropDownList ID="ddlCat" runat="server" AutoPostBack="True" 
                    DataSourceID="srcCats" DataTextField="Category" DataValueField="CategoryID"></asp:DropDownList>
                <br /><br />
                <asp:ListBox ID="lstByCat" runat="server" DataSourceID="srcByCat" 
                    DataTextField="Product" DataValueField="ProductID" CssClass="list-style" Height="80px"></asp:ListBox>
            </div>

            <!-- FIGURA 3: FILTRO POR TEXTBOX -->
            <div class="exercise-box">
                <h2>FIGURA 20-19</h2>
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Escriba aquí..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Filtrar" CssClass="btn" />
                <br /><br />
                <asp:ListBox ID="lstSearch" runat="server" DataSourceID="srcSearch" 
                    DataTextField="Product" DataValueField="ProductID" CssClass="list-style" Height="80px"></asp:ListBox>
            </div>

            <!-- FIGURA 4: FILTRO POR SESIÓN -->
            <div class="exercise-box">
                <h2>FIGURA 20-20</h2>
                <asp:ListBox ID="lstSession" runat="server" DataSourceID="srcSession" 
                    DataTextField="Product" DataValueField="ProductID" CssClass="list-style" Height="80px"></asp:ListBox>
            </div>
        </div>

        <!-- SQL DATA SOURCES -->
        <asp:SqlDataSource ID="srcGeneral" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlayConnectionString %>" 
            SelectCommand="SELECT ProductID, Product FROM Product ORDER BY Product"></asp:SqlDataSource>

        <asp:SqlDataSource ID="srcCats" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlayConnectionString %>" 
            SelectCommand="SELECT CategoryID, Category FROM Category ORDER BY Category"></asp:SqlDataSource>

        <asp:SqlDataSource ID="srcByCat" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlayConnectionString %>" 
            SelectCommand="SELECT ProductID, Product FROM Product WHERE CategoryID = @CategoryID">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlCat" Name="CategoryID" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="srcSearch" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlayConnectionString %>" 
            SelectCommand="SELECT ProductID, Product FROM Product WHERE Product LIKE '%' + @Prod + '%'">
            <SelectParameters>
                <asp:ControlParameter ControlID="txtSearch" Name="Prod" PropertyName="Text" Type="String" DefaultValue=" " />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="srcSession" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlayConnectionString %>" 
            SelectCommand="SELECT ProductID, Product FROM Product WHERE CategoryID = @SessID">
            <SelectParameters>
                <asp:SessionParameter Name="SessID" SessionField="intCategoryID" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

    </form>
</body>
</html>