using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SmartEventBookingSystem
{
    public partial class BookEvents : System.Web.UI.Page
    {
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadEvents();
            }
        }

        private void LoadEvents()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Events";

                SqlDataAdapter da = new SqlDataAdapter(query, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;

                GridView1.DataBind();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (e.CommandName == "BookEvent")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);

                int eventId = Convert.ToInt32(GridView1.Rows[rowIndex].Cells[0].Text);

                string userEmail = Session["UserEmail"].ToString();

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "INSERT INTO Bookings(UserEmail, EventID) VALUES(@UserEmail, @EventID)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@UserEmail", userEmail);

                    cmd.Parameters.AddWithValue("@EventID", eventId);

                    con.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Event Booked Successfully!";
            }
        }
    }
}