using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class choose_language : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string LabelError = "";
        string Language = string.Empty;

        Session["DataList_ParentChild"] = null;
        if (string.Equals(rbLanguage.SelectedItem.Text.Trim(), "Select"))
        {
            LabelError = "Please select all the Fields";
        }
        else if (string.Equals(rbLanguage.SelectedItem.Text.Trim(), "Select"))
        {
            LabelError = "Please select Language";
            rbLanguage.Focus();
        }
        Language = rbLanguage.SelectedItem.Text.Trim();
        CreateCookies(Language);
        if (string.Equals (Language, "English"))
        {
        Response.Redirect("registration.aspx");
        }
        else if (string.Equals (Language, "Tamil"))
        {
            Response.Redirect("registration-t.aspx");
        }
        else if (string.Equals (Language, "Malayalam"))
        {
            Response.Redirect("registration-m.aspx");
        }
        
       
    }
     
     public void CreateCookies(string stLanguage)
    {
       
        Session["Language"] = stLanguage.Trim();
    
    }
}
