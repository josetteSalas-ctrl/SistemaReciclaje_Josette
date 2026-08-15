using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication19.modelo;

namespace WebApplication19.logica
{
    public class logica_reciclaje
    {
        public static int AgregarReciclaje(int idUsuario, int casa, float cantidad, int tipo)
        {
            int retorno = 0;
            SqlConnection Conn = new SqlConnection();

            try
            {
                using (Conn = modelo.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("sp_agregarreciclaje", Conn)
                    {
                        CommandType = CommandType.StoredProcedure
                    };

                    cmd.Parameters.Add(new SqlParameter("@idUsuario", idUsuario));
                    cmd.Parameters.Add(new SqlParameter("@casa", casa));
                    cmd.Parameters.Add(new SqlParameter("@cantidad", cantidad));
                    cmd.Parameters.Add(new SqlParameter("@tipo", tipo));

                    retorno = cmd.ExecuteNonQuery();
                }
            }
            catch (SqlException)
            {
                retorno = -1;
            }
            finally
            {
                Conn.Close();
                Conn.Dispose();
            }

            return retorno;
        }

        public static DataTable ObtenerReciclajes()
        {
            DataTable tabla = new DataTable();
            SqlConnection Conn = new SqlConnection();

            try
            {
                using (Conn = modelo.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("sp_listarreciclajes", Conn)
                    {
                        CommandType = CommandType.StoredProcedure
                    };

                    SqlDataAdapter adaptador = new SqlDataAdapter(cmd);
                    adaptador.Fill(tabla);
                }
            }
            catch (SqlException)
            {
                return tabla;
            }
            finally
            {
                Conn.Close();
                Conn.Dispose();
            }

            return tabla;
        }

        public static DataTable ObtenerReportePorMaterial()
        {
            DataTable tabla = new DataTable();
            SqlConnection Conn = new SqlConnection();

            try
            {
                using (Conn = modelo.DBconn.obtenerConexion())
                {
                    SqlCommand cmd = new SqlCommand("sp_reportepormaterial", Conn)
                    {
                        CommandType = CommandType.StoredProcedure
                    };

                    SqlDataAdapter adaptador = new SqlDataAdapter(cmd);
                    adaptador.Fill(tabla);
                }
            }
            catch (SqlException)
            {
                return tabla;
            }
            finally
            {
                Conn.Close();
                Conn.Dispose();
            }

            return tabla;
        }
    }
}