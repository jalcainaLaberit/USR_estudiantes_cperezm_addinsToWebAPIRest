using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DemoAPIREST.Models
{
    public class DemoClass
    {
        public int ID { get; set; }
        public string Name { get; set; }
        public string FirstName { get; set; }
        public DemoSubClass properties { get; set; }

    }
}