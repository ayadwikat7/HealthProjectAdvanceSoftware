using HealthAidAPI.Data;
using HealthAidAPI.Models;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace HealthAidAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class NOGController : ControllerBase
    {
        ApplicationDbContext context = new ApplicationDbContext();
        [HttpGet("All")]
        public ActionResult GetAll()
        {
            var NGOs = context.NGO.ToList();
            return Ok(new { NGOs, message = ("return Data Sussefully") });
        }
        [HttpGet("Detalies/{id}")]
        public ActionResult GetById(int id)
        {
            var ngo = context.NGO.Find(id);
            if (ngo == null)
            {
                return NotFound(new { message = "NGO not found." });
            }
            return Ok(new { ngo, message = "Data returned successfully." });
        }
        [HttpDelete("Delete/{id}")]
        public ActionResult DeleteById(int id)
        {
            var ngo = context.NGO.Find(id);
            if (ngo == null)
            {
                return NotFound(new { message = "NGO not found." });
            }
            context.NGO.Remove(ngo);
            context.SaveChanges();
            return Ok(new { message = "NGO deleted successfully." });
        }
        //[HttpPatch("Update/{id}")]
        //public ActionResult UpdateById(int id, NGO updatedNgo) { 

        //    var ngo = context.NGO.Find(id);
        //    if (ngo == null)
        //    {
        //        return NotFound(new { message = "NGO not found." });
        //    }
        //    ngo.OrganizationName = updatedNgo.OrganizationName;
        //    ngo.AreaOfWork = updatedNgo.AreaOfWork;
        //    ngo.VerifiedStatus = updatedNgo.VerifiedStatus;
        //    ngo.ContactedPerson = updatedNgo.ContactedPerson;
        //    context.SaveChanges();
        //    return Ok(new { message = "NGO updated successfully." });
        //}

     
    }
}
