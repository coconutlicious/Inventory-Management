using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace InventorySystem
{
    public class StockIssueData
    {
        public static readonly string[] Departments =
        {
            "Visitor Services", "Venue Booking", "Event Operations", "Ticketing", "Catering", "Equipmenr Rental", "Lodging", "Transport", "Parking", "Maintenance", "Sports Services", "Training", "Customer Support", "Staff Services" };

        //current balance per item
        public const string BalanceSql = @" SELECT i.ItemID, i.ItemName, i.UnitCost, i.ReorderLevel, oi.RecordStatus, i.OpeningQuantity + ISNULL ((SELECT SUM(r.QuantityReceived - r.QuantityDamaged) 
FROM STOCK_RECEIPT r JOIN PURCHASE_ORDER p ON p.OrderID = r.OrderID WHERE p.ItemID = i.ItemID), 0) - ISNULL ((SELECT SUM(s.Quantity) FROM STOCK_ISSUE s WHERE s.ItemID = i.ItemID AND s.IssueID <> @id), 0) AS Available FROM STOCK_ITEM i";

        public static SqlConnection Open()
        {
            var conn = new SqlConnection(ConfigurationManager.COnnectionStrings["STOkMart"].ConnectionString);
            con.Open(); return con;
        }

        public static DataTable Query(string sql, params SqlParameter[] parameters)
        {
            using (var con = Open()) using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddRange(parameters);
                var table = new DataTable();
                new SqlDataAdapter(cmd).Fill(table);
                return table;
            }
        }

        public static void RequireLogin(HttpContext context)
        {
#if DEBUG
            if (context.Session["AdminID"] == null && context.Request.IsLocal)
                context.Session["AdminID"] = 1;
                
#endif

            if (context.Session["AdminID"] == null)
                context.Response.Redirect("~/Login.aspx", true);
        }
    }
}
