using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using NXSProject.Data;
using NXSProject.Models;

namespace NXSProject.Controllers
{
    public class DeliveryZonesController : Controller
    {
        private readonly AppDbContext _Context;
        public DeliveryZonesController(AppDbContext context)
        {
            _Context = context;
        }

        public IActionResult Index()
        {
            var shipments = _Context.Shipment
                .Include(s => s.User)
                .Select(s => new ShipmentDTo
                {
                    Name = s.Name,
                    Phone = s.Phone,
                    Price = s.Price,
                    Status = s.Status,
                    CreatedAt = s.CreatedAt,
                    UpdatedAt = s.UpdatedAt,
                    UserName = s.User.Name
                })
                .ToList();

            return View(shipments);
        }

        public IActionResult Add()
        {
            LoadUsers();
            return View();
        }

        [HttpPost]
        public async Task<IActionResult> Add(ShipmentDTo dTo)
        {
            if (ModelState.IsValid)
            {
                var shipment = new Shipment()
                {
                    Name = dTo.Name,
                    Phone = dTo.Phone,
                    Status = dTo.Status,
                    Price = dTo.Price,
                    UserID = dTo.UserID,
                };
                _Context.Shipment.Add(shipment);
                await _Context.SaveChangesAsync();
                return RedirectToAction("Index");
            }
            LoadUsers();
            return View(dTo);
        }

        private void LoadUsers()
        {
            var users = _Context.Users
                .Select(u => new { u.Id, u.Name })
                .ToList();

            ViewBag.Users = new SelectList(users, "Id", "Name");
        }

        public async Task<IActionResult> Search(string Search)
        {
            if (string.IsNullOrWhiteSpace(Search))
            {
                return RedirectToAction("Index");
            }
            else
            {
                var result = await _Context.Shipment
                    .Include(s => s.User)
                    .Where(s => s.Name.Contains(Search))
                    .Select(s => new ShipmentDTo
                    {
                        Name = s.Name,
                        Phone = s.Phone,
                        Price = s.Price,
                        Status = s.Status,
                        CreatedAt = s.CreatedAt,
                        UpdatedAt = s.UpdatedAt,
                        UserName = s.User.Name
                    })
                    .ToListAsync();

                return View("Index", result);
            }
        }
    }
}
