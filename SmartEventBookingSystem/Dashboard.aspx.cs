using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SmartEventBookingSystem
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] != null)
            {
                lblWelcome.Text = "Logged in as: " + Session["UserEmail"].ToString();
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }
    }
}