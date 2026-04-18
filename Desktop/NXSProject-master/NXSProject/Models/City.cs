using System.ComponentModel.DataAnnotations.Schema;
using NXSProject.Entities;

namespace NXSProject.Models
{
    public class City: IAuditable
    {  
        public int Id { get; set; }
        public string? Name { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime UpdatedAt { get; set; } = DateTime.Now;
        public int CountryID { get; set; }
        public Country? Country { get; set; }
      
        
    }
}
