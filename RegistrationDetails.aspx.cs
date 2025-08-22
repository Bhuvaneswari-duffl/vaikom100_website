using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class RegistrationDetails : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (Session["RegID"] != null)
            {
                lblRegID.Text = Session["RegID"].ToString();
            }
        }
        catch (Exception ex)
        {

        }
    }
    protected void button1_Click(object sender, EventArgs e)
    {
        try
        {
            Response.Redirect("quizlevels.aspx?RegID=" + Session["RegID"].ToString());
        }
        catch (Exception ex)
        {

        }
    }
}