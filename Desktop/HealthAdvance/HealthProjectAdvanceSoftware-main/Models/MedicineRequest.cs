using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HealthAidAPI.Models
{
    public class MedicineRequest
    {
        public int MedicineRequestId { get; set; }

        [Required]
        public string MedicineName { get; set; }

        public int Quantity { get; set; }
        public string Status { get; set; }
        public DateTime RequestDate { get; set; } = DateTime.UtcNow;

        public int? PatientId { get; set; }
        public virtual Patient Patient { get; set; }

        public virtual Transaction Transaction { get; set; }

    }
}
