using System.ComponentModel.DataAnnotations;
using NXSProject.Entities;

namespace NXSProject.Models
{
    public class Zone : IAuditable
    {
        public int Id { get; set; }

        [Required, MaxLength(100)]
        public string? Name { get; set; } 

        [Range(0, double.MaxValue)]
        public decimal Price { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime UpdatedAt { get; set; } = DateTime.Now;

        public int CountryId { get; set; }
        public Country? Country { get; set; } 

    }
}
