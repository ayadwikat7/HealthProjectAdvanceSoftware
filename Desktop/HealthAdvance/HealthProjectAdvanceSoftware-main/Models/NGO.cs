using System.ComponentModel.DataAnnotations;

namespace HealthAidAPI.Models
{
    public class NGO
    {
        public int NGOId { get; set; }
        [Required(ErrorMessage = "Organization name is required.")]
        [MaxLength(100, ErrorMessage = "Organization name cannot exceed 100 characters.")]
        [MinLength(8, ErrorMessage = "Organization name must be at least 8 characters long.")]
        public string OrganizationName { get; set; }

        [Required(ErrorMessage = "Area of work is required.")]
        [MaxLength(100, ErrorMessage = "Area of work cannot exceed 100 characters.")]
        [MinLength(15, ErrorMessage = "Area of work must be at least 15 characters long.")]
        public string AreaOfWork { get; set; }

        [Required(ErrorMessage ="Status is Required")]
        [MaxLength(20, ErrorMessage = "Status  cannot exceed 20 characters.")]
        [MinLength(5, ErrorMessage = "Status must be at least 5 characters long.")]
        public string VerifiedStatus { get; set; }
        [Required(ErrorMessage = "Name of Contact Person is Required")]
        [MaxLength(25, ErrorMessage = "Name of Contact Person cannot exceed 25 characters.")]
        [MinLength(5, ErrorMessage = "Name of Contact Person must be at least 5 characters long.")]
        public string ContactedPerson { get; set; }

        public ICollection<NgoMession> NgoMessions { get; set; }
        public ICollection<Equipment> Equipments { get; set; }
        public ICollection<Patient> Patients { get; set; }
    }
}
