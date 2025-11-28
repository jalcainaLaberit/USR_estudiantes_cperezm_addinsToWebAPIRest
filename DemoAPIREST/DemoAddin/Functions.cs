using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DemoAddin
{

    public class Functions
    {
        private static readonly log4net.ILog log = log4net.LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        public int Add(int a, int b)
        {
            log.Debug(string.Format("Sumando {0} + {1}",a,b));
            return a + b;
        }

        public int Sub(int a, int b)
        { 
            return (a - b); 
        }

        public int Div(int a, int b)
        {
            try
            {
                return a / b;
            }
            catch (Exception ex)
            {
                log.Error(ex.Message);
                throw new Exception(ex.Message);
            }
           
        }

        /// <summary>
        /// Método que devuelve ....
        /// </summary>
        /// <param name="numero">Número de ....</param>
        /// <param name="cadena1">Cadena de nosemenos..</param>
        /// <param name="cadena2">Cadena de nosecuantos...</param>
        /// <returns></returns>
        public Resultado GetResultado(int numero, string cadena1,string cadena2)
        {
            // Debug, informamos objeto y lo devolvemos
            log.Debug(string.Format("Numero: {0}, cadena1: {1}, cadena2: {2}", numero, cadena1, cadena2));
            Resultado resultado = new Resultado();
            resultado.Id = 10000 + numero;
            resultado.Code = cadena1 + cadena2;
            return resultado;
        }

    }
}
