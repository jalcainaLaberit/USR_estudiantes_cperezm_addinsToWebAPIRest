using Microsoft.VisualStudio.TestTools.UnitTesting;
using DemoAddin;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DemoAddin.Tests
{
    [TestClass()]
    public class FunctionsTests
    {
        [TestMethod()]
        public void AddTest()
        {
            Functions f = new Functions();
            Assert.AreEqual(5, f.Add(1,4));
        }

        [TestMethod()]
        public void SubTest()
        {
            Functions f = new Functions();
            Assert.AreEqual(1, f.Sub(5, 4));
        }

        [TestMethod()]
        public void DivTest()
        {
            Functions f = new Functions();
            Assert.AreEqual(3, f.Div(9, 3));
        }

        [TestMethod()]
        public void DivTestError()
        {
            try
            {
                Functions f = new Functions();
                f.Div(0, 4);
                Assert.Fail();
            }
            catch
            {
                Assert.AreEqual(1, 1);             
            }
           
        }

    }
}