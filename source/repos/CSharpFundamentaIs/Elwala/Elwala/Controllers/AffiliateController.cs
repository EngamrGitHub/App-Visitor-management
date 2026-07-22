using Microsoft.AspNetCore.Mvc;
using Elwala.Models;
using Elwala.Services;
using Elwala.Data;
using Microsoft.EntityFrameworkCore;
namespace Elwala.Controllers
{
    public class AffiliateController : Controller
    {
        private readonly IAffiliateService _affiliateService;
        private readonly ApplicationDbContext _context;

        public AffiliateController(IAffiliateService affiliateService, ApplicationDbContext context)
        {
            _affiliateService = affiliateService;
            _context = context;
        }

        [HttpGet]
        public IActionResult Index()
        {
            // Redirect to the new Admin Affiliate flow in HomeController
            return RedirectToAction("Affiliate", "Home");
        }

        [HttpPost]
        public async Task<IActionResult> Submit(AffiliateRequest request)
        {
            if (!ModelState.IsValid)
            {
                return View("Index", request);
            }

            var response = await _affiliateService.GenerateAffiliateLinkAsync(request);

            if (response.Success && !string.IsNullOrEmpty(response.AffiliateUrl))
            {
                return Redirect(response.AffiliateUrl);
            }

            ModelState.AddModelError(string.Empty, response.ErrorMessage ?? "Failed to generate affiliate link.");
            return View("Index", request);
        }

        [HttpPost("api/affiliate/visit/{slug?}")]
        [HttpGet("api/affiliate/visit/{slug?}")]
        public async Task<IActionResult> TrackVisitBySlug(
            [FromRoute] string? slug = null,
            [FromQuery(Name = "slug")] string? querySlug = null,
            [FromQuery(Name = "ref")] string? queryRef = null)
        {
            var targetSlug = (slug ?? querySlug ?? queryRef)?.Trim().ToLower();

            if (string.IsNullOrEmpty(targetSlug))
            {
                return BadRequest(new { success = false, message = "Slug or ref parameter is required" });
            }

            var affiliate = await _context.AffiliateRequests
                .Include(a => a.Payments)
                .FirstOrDefaultAsync(a => a.Slug != null && a.Slug.ToLower() == targetSlug);

            if (affiliate == null)
            {
                return NotFound(new { success = false, message = $"Affiliate with slug '{targetSlug}' not found" });
            }

            // Increment visit count
            affiliate.VisitCount += 1;

            // Add new pending payment record for this visit
            var pendingPayment = new AffiliatePayment
            {
                AffiliateRequestId = affiliate.Id,
                Status = AffiliateStatus.Pending,
                CreatedAt = DateTime.UtcNow
            };
            _context.AffiliatePayments.Add(pendingPayment);

            await _context.SaveChangesAsync();

            var pendingCount = affiliate.Payments.Count(p => p.Status == AffiliateStatus.Pending);

            return Ok(new
            {
                success = true,
                message = "Visit recorded and pending status added successfully",
                slug = affiliate.Slug,
                visitCount = affiliate.VisitCount,
                pendingCount = pendingCount
            });
        }

        [HttpPost("api/affiliate/payment-success/{slug}")]
        public async Task<IActionResult> PaymentSuccessBySlug(string slug)
        {
            // 1. البحث عن المسوق بالـ Slug
            var affiliate = await _context.AffiliateRequests
                .Include(a => a.Payments)
                .FirstOrDefaultAsync(a => a.Slug == slug);

            if (affiliate == null)
            {
                return NotFound(new { success = false, message = "Affiliate not found" });
            }

            // 2. البحث عن سجل قيد الانتظار الخاص به
            var pendingPayment = affiliate.Payments
                .Where(p => p.Status == AffiliateStatus.Pending)
                .OrderBy(p => p.CreatedAt)
                .FirstOrDefault();

            if (pendingPayment != null)
            {
                // تحويل الحالة من Pending إلى Approved وتحديث العداد
                pendingPayment.Status = AffiliateStatus.Approved;
                affiliate.Count += 1;
            }
            else
            {
                // إذا لم يوجد سجل معلق، ننشئ سجل جديد مقترن
                var approvedPayment = new AffiliatePayment
                {
                    AffiliateRequestId = affiliate.Id,
                    Status = AffiliateStatus.Approved,
                    CreatedAt = DateTime.UtcNow
                };
                _context.AffiliatePayments.Add(approvedPayment);
                affiliate.Count += 1;
            }

            await _context.SaveChangesAsync();
            return Ok(new { 
                success = true, 
                message = "Payment updated successfully for Affiliate",
                successCount = affiliate.Count,
                visitCount = affiliate.VisitCount
            });
        }
    }
}
