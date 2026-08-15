using System;
using WebApplication19.modelo;

namespace WebApplication19.vista
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void bingresar_Click(object sender, EventArgs e)
        {
            cls_usuario usuario = logica.logica_usuario.ValidarUsuario(
                txtusuario.Text,
                txtclave.Text
            );

            if (usuario != null)
            {
                Session["idUsuario"] = usuario.id;
                Session["nombreUsuario"] = usuario.nombre;

                Response.Redirect("Reciclaje.aspx");
            }
            else
            {
                lblmensaje.Text = "Usuario o contraseña incorrectos.";
            }
        }
    }
}