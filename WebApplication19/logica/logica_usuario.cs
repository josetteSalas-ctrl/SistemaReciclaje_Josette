using System;
using System.Data;
using System.Data.SqlClient;
using WebApplication19.modelo;

namespace WebApplication19.logica
{
    public class logica_usuario
    {
        public static cls_usuario ValidarUsuario(string usuario, string clave)
        {
            cls_usuario user = null;
            SqlConnection Conn = new SqlConnection();

            try
            {
                using (Conn = modelo.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("sp_validarusuario", Conn)
                    {
                        CommandType = CommandType.StoredProcedure
                    };

                    cmd.Parameters.Add(new SqlParameter("@usuario", usuario));
                    cmd.Parameters.Add(new SqlParameter("@clave", clave));

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            user = new cls_usuario();

                            user.id = reader.GetInt32(0);
                            user.usuario = reader.GetString(1);
                            user.clave = reader.GetString(2);
                            user.nombre = reader.GetString(3);
                        }
                    }
                }
            }
            catch (SqlException)
            {
                user = null;
            }
            finally
            {
                Conn.Close();
                Conn.Dispose();
            }

            return user;
        }
    }
}