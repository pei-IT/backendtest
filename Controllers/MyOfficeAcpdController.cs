using BackendTest.Data;
using BackendTest.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace BackendTest.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class MyOfficeAcpdController : ControllerBase
    {
        private readonly MyOfficeContext _context;

        public MyOfficeAcpdController(MyOfficeContext context)
        {
            _context = context;
        }

        /// <summary>
        /// 查詢所有資料
        /// </summary>
        /// <returns>回傳所有 ACPD 資料</returns>
        // GET: api/myofficeacpd
        [HttpGet]
        public async Task<ActionResult<IEnumerable<MyOfficeAcpd>>> GetMyOfficeAcpds()
        {
            return await _context.MyOfficeAcpds.ToListAsync();
        }

        /// <summary>
        /// 查詢單筆資料
        /// </summary>
        /// <param name="id">ACPD_SID</param>
        /// <returns>回傳指定 ID 的資料</returns>
        // GET: api/myofficeacpd/5
        [HttpGet("{id}")]
        public async Task<ActionResult<MyOfficeAcpd>> GetMyOfficeAcpd(string id)
        {
            var myOfficeAcpd = await _context.MyOfficeAcpds.FindAsync(id);

            if (myOfficeAcpd == null)
            {
                return NotFound();
            }

            return myOfficeAcpd;
        }

        /// <summary>
        /// 新增資料
        /// </summary>
        /// <remarks>
        /// 測試資料範例:
        /// 
        ///     POST /api/myofficeacpd
        ///     {
        ///        "acpdSid": "A0001001000000000011",
        ///        "acpdCname": "王大明",
        ///        "acpdEname": "Wang Da Ming",
        ///        "acpdSname": "大明",
        ///        "acpdEmail": "daming@example.com",
        ///        "acpdStatus": 0,
        ///        "acpdStop": false,
        ///        "acpdLoginId": "daming",
        ///        "acpdLoginPwd": "Password123!",
        ///        "acpdMemo": "測試新增資料",
        ///        "acpdNowId": "SYSTEM",
        ///        "acpdUpdId": "SYSTEM"
        ///     }
        /// 
        /// </remarks>
        /// <param name="myOfficeAcpd">新增的資料內容</param>
        /// <returns>回傳建立的資料</returns>
        // POST: api/myofficeacpd
        [HttpPost]
        public async Task<ActionResult<MyOfficeAcpd>> PostMyOfficeAcpd(MyOfficeAcpd myOfficeAcpd)
        {
            _context.MyOfficeAcpds.Add(myOfficeAcpd);
            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateException)
            {
                if (MyOfficeAcpdExists(myOfficeAcpd.AcpdSid))
                {
                    return Conflict();
                }
                else
                {
                    throw;
                }
            }

            return CreatedAtAction(nameof(GetMyOfficeAcpd), new { id = myOfficeAcpd.AcpdSid }, myOfficeAcpd);
        }

        /// <summary>
        /// 更新資料
        /// </summary>
        /// <remarks>
        /// 測試資料範例:
        /// 
        ///     PUT /api/myofficeacpd/A0001001000000000011
        ///     {
        ///        "acpdSid": "A0001001000000000011",
        ///        "acpdCname": "王大明(已更新)",
        ///        "acpdEname": "Wang Da Ming Update",
        ///        "acpdSname": "大大",
        ///        "acpdEmail": "updated@example.com",
        ///        "acpdStatus": 1,
        ///        "acpdStop": false,
        ///        "acpdLoginId": "daming",
        ///        "acpdLoginPwd": "NewPassword123!",
        ///        "acpdMemo": "測試更新資料",
        ///        "acpdUpdId": "ADMIN001"
        ///     }
        /// 
        /// </remarks>
        /// <param name="id">ACPD_SID</param>
        /// <param name="myOfficeAcpd">更新的資料內容</param>
        /// <returns>無內容</returns>
        // PUT: api/myofficeacpd/5
        [HttpPut("{id}")]
        public async Task<IActionResult> PutMyOfficeAcpd(string id, MyOfficeAcpd myOfficeAcpd)
        {
            if (id != myOfficeAcpd.AcpdSid)
            {
                return BadRequest();
            }

            myOfficeAcpd.AcpdUpdDateTime = DateTime.Now;
            _context.Entry(myOfficeAcpd).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!MyOfficeAcpdExists(id))
                {
                    return NotFound();
                }
                else
                {
                    throw;
                }
            }

            return NoContent();
        }

        /// <summary>
        /// 刪除資料
        /// </summary>
        /// <param name="id">ACPD_SID</param>
        /// <returns>無內容</returns>
        // DELETE: api/myofficeacpd/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteMyOfficeAcpd(string id)
        {
            var myOfficeAcpd = await _context.MyOfficeAcpds.FindAsync(id);
            if (myOfficeAcpd == null)
            {
                return NotFound();
            }

            _context.MyOfficeAcpds.Remove(myOfficeAcpd);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool MyOfficeAcpdExists(string id)
        {
            return _context.MyOfficeAcpds.Any(e => e.AcpdSid == id);
        }
    }
}
