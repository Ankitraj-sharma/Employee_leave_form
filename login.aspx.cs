using System;

namespace Prac5
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Username and Password check
            if (txtUsername.Text == "Ankit" &&
                txtPassword.Text == "1234")
            {
                // Username ko Session me store karna
                Session["Username"] = txtUsername.Text;

                // Login successful message
                lblMessage.Text =
                    "Login successful.";

                // Default page par jana
                Response.Redirect("Default.aspx");
            }
            else
            {
                // Invalid login
                lblMessage.Text =
                    "Invalid username or password.";
            }
        }
    }
}