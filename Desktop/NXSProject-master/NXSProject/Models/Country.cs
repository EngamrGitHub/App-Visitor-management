using NXSProject.Entities;

namespace NXSProject.Models
{
    public class Country: IAuditable
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime UpdatedAt { get; set; } = DateTime.Now;
        public List<City>? Cities { get; set; }
        public List<Zone>? Zones { get; set; }  
    }
}
