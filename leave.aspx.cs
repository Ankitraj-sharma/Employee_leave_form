using System;
using System.Web;

namespace Prac5
{
    public partial class Leave : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Login check
            if (Session["Username"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Login user ka naam Employee Name me show karna
                txtEmployeeName.Text =
                    Session["Username"].ToString();

                // Session se Leave Date lena
                if (Session["LeaveDate"] != null)
                {
                    string date =
                        Session["LeaveDate"].ToString();

                    txtLeaveDate.Text = date;
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Employee name ko Cookie me store karna
            HttpCookie cookie =
                new HttpCookie("EmployeeName");

            cookie.Value =
                txtEmployeeName.Text;

            cookie.Expires =
                DateTime.Now.AddDays(7);

            Response.Cookies.Add(cookie);

            // Leave details Session me store
            Session["EmployeeName"] =
                txtEmployeeName.Text;

            Session["LeaveType"] =
                ddlLeaveType.SelectedItem.Text;

            Session["Reason"] =
                txtReason.Text;

            Session["Replacement"] =
                replacement.SelectedItem.Text;

            // Confirmation
            lblMessage.Text =
                "Leave application submitted successfully.<br/>" +
                "Employee Name: " + txtEmployeeName.Text + "<br/>" +
                "Leave Type: " + ddlLeaveType.SelectedItem.Text + "<br/>" +
                "Leave Date: " + txtLeaveDate.Text + "<br/>" +
                "Reason: " + txtReason.Text + "<br/>" +
                replacement.SelectedItem.Text +
                " Will take charge";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Session clear
            Session.Clear();
            Session.Abandon();

            // Login page par redirect
            Response.Redirect("Login.aspx");
        }
    }
}