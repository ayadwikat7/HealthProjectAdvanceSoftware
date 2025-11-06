using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HealthAidAPI.Models
{
    public class Transaction
    {
        public int TransactionId { get; set; }

        [Required]
        public decimal Amount { get; set; }

        [StringLength(20)]
        public string Status { get; set; }

        public DateTime Date { get; set; } = DateTime.UtcNow;

        public int? ConsultationId { get; set; }
        public virtual Consultation Consultation { get; set; }

        public int? DonationId { get; set; }
        public virtual Donation Donation { get; set; }

        [ForeignKey(nameof(MedicineRequest))]
        public int? MedicineRequestId { get; set; }  
        public virtual MedicineRequest MedicineRequest { get; set; }

        public int? UserId { get; set; }
        public virtual User User { get; set; }
    }
}
