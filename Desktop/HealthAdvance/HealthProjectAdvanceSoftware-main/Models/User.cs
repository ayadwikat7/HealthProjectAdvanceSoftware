using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Drawing;
using System.Numerics;

namespace HealthAidAPI.Models
{
    public class User
    {
        [Key]
        
        public int Id { get; set; }

        [Required]
        [MinLength(3, ErrorMessage = "Shortest First Name Cant create with name less than 3 chachter")]
        [MaxLength(10, ErrorMessage = "Too leongth Fisrt Name Cannot exeted 10 charcter")]
        public string FName { get; set; }

        [Required]
        [MinLength(3, ErrorMessage = "Shortest Last Name Cant create with name less than 3 chachter")]
        [MaxLength(10, ErrorMessage = "Too leongth Last Name Cannot exeted 10 charcter")]
        public string LName { get; set; }

        [Required, EmailAddress(ErrorMessage ="Fromat invalid")]
        public string Email { get; set; }

        [Required(ErrorMessage ="Password is Required")]
        public string Password { get; set; }

        [StringLength(15)]
        public string Phone { get; set; }
        [Required(ErrorMessage ="Country Name is Required")]
        [MinLength(3, ErrorMessage = "Shortest Country Name Cant create with Country name less than 3 chachter")]
        [MaxLength(15, ErrorMessage = "Too leongth Country Name Cannot exeted 15 charcter")]
        public string Country { get; set; }

        [Required(ErrorMessage = "Country Name is Required")]
        [MinLength(3, ErrorMessage = "Shortest Country Name Cant create with City name less than 3 chachter")]
        [MaxLength(15, ErrorMessage = "Too leongth City Name Cannot exeted 15 charcter")]
        public string City { get; set; }

        [Required(ErrorMessage = "Street Name is Required")]
        [MinLength(3, ErrorMessage = "Shortest Street Name Cant create with name less than 3 chachter")]
        [MaxLength(35, ErrorMessage = "Too leongth Street Name Cannot exeted 35 charcter")]
        public string Street { get; set; }

        [StringLength(50)]
        public string Role { get; set; }

        [StringLength(20)]
        public string Status { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;


        public virtual Doctor Doctor { get; set; }
        public virtual Patient Patient { get; set; }
        public virtual Donor Donor { get; set; }

        public virtual ICollection<Transaction> Transactions { get; set; } = new HashSet<Transaction>();
        public virtual ICollection<HealthGuide> HealthGuides { get; set; } = new HashSet<HealthGuide>();
        public virtual ICollection<Notification> SentNotifications { get; set; } = new HashSet<Notification>();
        public virtual ICollection<Notification> ReceivedNotifications { get; set; } = new HashSet<Notification>();
        public virtual ICollection<Message> SentMessages { get; set; } = new HashSet<Message>();
        public virtual ICollection<Message> ReceivedMessages { get; set; } = new HashSet<Message>();
        public virtual ICollection<Rating> Ratings { get; set; } = new HashSet<Rating>();
    }
}
