using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication19.modelo
{
    public class cls_reciclaje
    {
        public int id { get; set; }
        public int idUsuario { get; set; }
        public int casa { get; set; }
        public float cantidad { get; set; }
        public int tipo { get; set; }
    }
}