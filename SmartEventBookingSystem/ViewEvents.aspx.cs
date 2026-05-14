using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SmartEventBookingSystem
{
    public partial class ViewEvents : System.Web.UI.Page
    {
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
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

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int eventId = Convert.ToInt32(GridView1.Rows[e.RowIndex].Cells[0].Text);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Events WHERE EventID=@EventID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@EventID", eventId);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            LoadEvents();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;

            LoadEvents();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;

            LoadEvents();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int eventId = Convert.ToInt32(GridView1.Rows[e.RowIndex].Cells[0].Text);

            string eventName = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;

            string description = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;

            string eventDate = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;

            string price = ((TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Text;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Events SET EventName=@EventName, Description=@Description, EventDate=@EventDate, Price=@Price WHERE EventID=@EventID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@EventID", eventId);

                cmd.Parameters.AddWithValue("@EventName", eventName);

                cmd.Parameters.AddWithValue("@Description", description);

                cmd.Parameters.AddWithValue("@EventDate", Convert.ToDateTime(eventDate));

                cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(price));

                con.Open();

                cmd.ExecuteNonQuery();
            }

            GridView1.EditIndex = -1;

            LoadEvents();
        }
    }
}