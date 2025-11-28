using DemoAPIREST.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;
using System.Web.Mvc;

namespace DemoAPIREST.Controllers
{
    public class DemoController : ApiController
    {
        private static readonly log4net.ILog log = log4net.LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        // GET: Demo
        public DemoClass Get()
        {
            DemoClass demo = new DemoClass();
            demo.Name = "nombre";
            demo.ID = 1;
            demo.FirstName = "apellido";
            demo.properties = new DemoSubClass();
            demo.properties.Prop1 = "propiedad1";
            demo.properties.Prop2 = "propiedad2";

            return demo;

        }


    }
}