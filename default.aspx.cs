using System;

namespace Prac5
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Login check
            if (Session["Username"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // User ka naam display karna
            if (!IsPostBack)
            {
                lblWelcome.Text =
                    "Welcome, " + Session["Username"].ToString();
            }
        }

        protected void Calendar1_SelectionChanged(
            object sender,
            EventArgs e)
        {
            // Calendar se selected date lena
            DateTime selectedDate =
                Calendar1.SelectedDate;

            // Date ko String me convert karna
            string date =
                selectedDate.ToString("dd-MM-yyyy");

            // Session me String store karna
            Session["LeaveDate"] = date;

            // Selected date screen par show karna
            lblDate.Text =
                "Selected Date: " + date;
        }

        protected void btnLeave_Click(object sender, EventArgs e)
        {
            // Date select ki hai tabhi Leave page par jana
            if (Session["LeaveDate"] != null)
            {
                Response.Redirect("Leave.aspx");
            }
            else
            {
                lblDate.Text =
                    "Please select a date first.";
            }
        }
    }
}