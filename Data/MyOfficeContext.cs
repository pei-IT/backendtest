using BackendTest.Models;
using Microsoft.EntityFrameworkCore;

namespace BackendTest.Data
{
    public class MyOfficeContext : DbContext
    {
        public MyOfficeContext(DbContextOptions<MyOfficeContext> options)
            : base(options)
        {
        }

        public DbSet<MyOfficeAcpd> MyOfficeAcpds { get; set; } = null!;

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<MyOfficeAcpd>(entity =>
            {
                entity.HasKey(e => e.AcpdSid);

                entity.Property(e => e.AcpdSid)
                    .IsFixedLength()
                    .HasColumnType("char(20)");

                entity.Property(e => e.AcpdStatus).HasDefaultValue((byte)0);
                entity.Property(e => e.AcpdStop).HasDefaultValue(false);
                entity.Property(e => e.AcpdNowDateTime).HasDefaultValueSql("(getdate())");
                entity.Property(e => e.AcpdUpdDateTime).HasDefaultValueSql("(getdate())");
            });
        }
    }
}
