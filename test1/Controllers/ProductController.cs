using Microsoft.AspNetCore.Mvc;

namespace test1.Controllers
{
    public class ProductController : Controller
    {
        public IActionResult Index()
        {
            return View();
        }
    }
}
