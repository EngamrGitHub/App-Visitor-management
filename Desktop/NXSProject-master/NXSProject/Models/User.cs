namespace NXSProject.Models
{
    public class User
    {
        public int Id { get; set; }
        public string? Name { get; set; }

        public string? Email { get; set; }

        public string? PhoneNumber { get; set; }

        public List<Shipment>? Shipment { get; set; }
    }
}
