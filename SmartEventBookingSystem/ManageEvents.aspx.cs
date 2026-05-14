using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace SmartEventBookingSystem
{
    public partial class ManageEvents : System.Web.UI.Page
    {
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddEvent_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "INSERT INTO Events(EventName, Description, EventDate, Price) VALUES(@EventName, @Description, @EventDate, @Price)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@EventName", txtEventName.Text);

                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text);

                    cmd.Parameters.AddWithValue("@EventDate", Convert.ToDateTime(txtDate.Text));

                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));

                    con.Open();

                    cmd.ExecuteNonQuery();

                    lblMessage.Text = "Event Added Successfully!";

                    txtEventName.Text = "";

                    txtDescription.Text = "";

                    txtDate.Text = "";

                    txtPrice.Text = "";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }
    }
}