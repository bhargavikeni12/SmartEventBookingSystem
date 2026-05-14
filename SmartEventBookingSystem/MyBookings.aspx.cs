using System;
using System.Data;
using System.Data.SqlClient;

namespace SmartEventBookingSystem
{
    public partial class MyBookings : System.Web.UI.Page
    {
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                lblUser.Text = "Logged in as: " + Session["UserEmail"].ToString();

                if (!IsPostBack)
                {
                    LoadMyBookings();
                }
            }
        }

        private void LoadMyBookings()
        {
            string userEmail = Session["UserEmail"].ToString();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT 
                                    B.BookingID,
                                    E.EventName,
                                    E.Description,
                                    E.EventDate,
                                    E.Price,
                                    B.BookingDate
                                 FROM Bookings B
                                 INNER JOIN Events E ON B.EventID = E.EventID
                                 WHERE B.UserEmail = @UserEmail";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserEmail", userEmail);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;

                GridView1.DataBind();
            }
        }
    }
}