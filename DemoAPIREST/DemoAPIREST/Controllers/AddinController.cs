using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;


namespace DemoAPIREST.Controllers
{
    public class AddinController : ApiController
    {
        private static readonly log4net.ILog log = log4net.LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);
        
        [HttpPost]
        public DemoAddin.Resultado GetResultado(Models.Entrada entrada)
        {
            try
            {
                log.Debug("Entrando en addin");
                DemoAddin.Functions func = new DemoAddin.Functions();
                DemoAddin.Resultado resultado = func.GetResultado(entrada.numero, entrada.cadena1, entrada.cadena2);
                return resultado;
            }
            catch (Exception ex)
            {
                log.Debug(ex.Message);
                throw ex;
            }
         
        }
    }
}