using System;
using System.Collections.Generic;
using WebApplication19.modelo;

namespace WebApplication19.vista
{
    public partial class Reciclaje : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["idUsuario"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblusuario.Text = "Usuario: " + Session["nombreUsuario"].ToString();

            if (!IsPostBack)
            {
                CargarTipos();
                CargarReciclajes();
                CargarReporte();
            }
        }

        private void CargarTipos()
        {
            List<cls_tipo> tipos = logica.logica_tipo.ObtenerTipos();

            ddlTipo.DataSource = tipos;
            ddlTipo.DataTextField = "nombre";
            ddlTipo.DataValueField = "id";
            ddlTipo.DataBind();
        }

        protected void bagregar_Click(object sender, EventArgs e)
        {
            int idUsuario = Convert.ToInt32(Session["idUsuario"]);
            int casa = Convert.ToInt32(txtcasa.Text);
            float cantidad = Convert.ToSingle(txtcantidad.Text);
            int tipo = Convert.ToInt32(ddlTipo.SelectedValue);

            int resultado = logica.logica_reciclaje.AgregarReciclaje(
                idUsuario,
                casa,
                cantidad,
                tipo
            );

            if (resultado > 0)
            {
                lblmensaje.Text = "Reciclaje registrado correctamente.";

                txtcasa.Text = "";
                txtcantidad.Text = "";

                CargarReciclajes();
                CargarReporte();
            }
            else
            {
                lblmensaje.Text = "No se pudo registrar el reciclaje.";
            }
        }

        private void CargarReciclajes()
        {
            GridView1.DataSource = logica.logica_reciclaje.ObtenerReciclajes();
            GridView1.DataBind();
        }
        private void CargarReporte()
        {
            GridViewReporte.DataSource = logica.logica_reciclaje.ObtenerReportePorMaterial();
            GridViewReporte.DataBind();
        }
        protected void bcerrarsesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}