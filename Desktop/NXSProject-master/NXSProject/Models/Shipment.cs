using NXSProject.Entities;

namespace NXSProject.Models
{

    public class Shipment:IAuditable
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public string? Phone { get; set; }
        public decimal Price { get; set; }
        public string? Status { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime UpdatedAt { get ; set ; } = DateTime.Now;
       
        public User? User { get; set; }
        public int UserID { get; set; }
    }
}
