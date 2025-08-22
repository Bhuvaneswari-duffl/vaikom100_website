using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Net.Mail;
using System.Net;

public partial class registrationform : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string stLanguage = string.Empty;
        if (Session["Language"] == null)
            {
                Response.Redirect("choose-language.aspx", false);
            }
            
            else
            {
                 if (!IsPostBack)
                {
                stLanguage = Session["Language"].ToString();
                }
            }

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string LabelError = "";

        if (string.IsNullOrEmpty(txtFirstName.Text) && string.IsNullOrEmpty(txtLastName.Text) && string.IsNullOrEmpty(txtDOB.Text)
            && string.IsNullOrEmpty(txtEmail.Text) && string.Equals(ddlCountry.SelectedItem.Text, "Select Country")
            && string.IsNullOrEmpty(txtAddrLine.Text) && string.IsNullOrEmpty(txtCity.Text) && string.IsNullOrEmpty(txtState.Text) &&
            string.IsNullOrEmpty(txtZipcode.Text))
        {
            LabelError = "Please Enter all the Fields";
        }
        else if (string.IsNullOrEmpty(txtFirstName.Text))
        {
            LabelError = "Please enter First Name";
            txtFirstName.Focus();
        }
        else if (string.IsNullOrEmpty(txtLastName.Text))
        {
            LabelError = "Please enter Last Name";
            txtLastName.Focus();
        }
        else if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
        {
            LabelError = "Please enter Date of Birth";
            txtDOB.Focus();
        }

        else if (string.IsNullOrEmpty(txtEmail.Text))
        {
            LabelError = "Please enter Email Address";
            txtEmail.Focus();
        }
        else if (string.Equals(ddlCountry.SelectedItem.Text, "Select"))
        {
            LabelError = "Please Select Country";
            ddlCountry.Focus();
        }
        else if (string.IsNullOrEmpty(txtCity.Text))
        {
            LabelError = "Please enter city";
            txtCity.Focus();
        }
        else if (string.IsNullOrEmpty(txtState.Text))
        {
            LabelError = "Please enter state";
            txtState.Focus();
        }
        else if (string.IsNullOrEmpty(txtZipcode.Text))
        {
            LabelError = "Please enter Zip Code";
            txtZipcode.Focus();
        }
        else if (string.IsNullOrEmpty(txtVerification.Text))
        {
            LabelError = "Please enter verification Code";
            txtZipcode.Focus();
        }
        if (string.IsNullOrEmpty(LabelError))
        {
            string code = string.Empty;
            if (!string.IsNullOrEmpty(hdncode.Value))
                code = hdncode.Value.ToString().Replace(" ", "").Trim();
            if (string.Equals(code, txtVerification.Text.Trim()))
            {
                lblMesg.Text = "";
                exampleModalCenter.Attributes.Add("style", "display:none;");
                InsertRegistration();
               
            }
            else
            {
                exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                btnSubmit.Text = "Submit";
                lblMesg.Text = "Please enter valid verification code";
            }

        }
        else
        {
            exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
            btnSubmit.Text = "Submit";
            lblMesg.Text = LabelError.Trim();
            //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('" + LabelError.Trim() + "');</script>");
        }
    }

    public void InsertRegistration()
    {
        string FirstName = string.Empty;
        string LastName = string.Empty;
        string DOB = string.Empty;
        string EmailAddress = string.Empty;
        string AddrLine1 = string.Empty;        
        string ContactNo = string.Empty;
        string Country = string.Empty;
        string City = string.Empty;
        string State = string.Empty;
        string ZipCode = string.Empty;
        string AreYou = string.Empty;
        string Language = string.Empty;

        if (!string.IsNullOrEmpty(txtFirstName.Text.Trim()))
            FirstName = txtFirstName.Text.Trim();
        if (!string.IsNullOrEmpty(txtLastName.Text.Trim()))
            LastName = txtLastName.Text.Trim();
        if (!string.IsNullOrEmpty(txtEmail.Text.Trim()))
            EmailAddress = txtEmail.Text.Trim();
        if (!string.IsNullOrEmpty(txtAddrLine.Text.Trim()))
            AddrLine1 = txtAddrLine.Text.Trim();
        if (!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))
            ContactNo = txtMobileNo.Text.Trim();
        if (!string.Equals(ddlCountry.SelectedItem.Text, "Select Country"))
            Country = ddlCountry.SelectedItem.Text.Trim();
        if (!string.IsNullOrEmpty(txtCity.Text.Trim()))
            City = txtCity.Text.Trim();
        if (!string.IsNullOrEmpty(txtState.Text.Trim()))
            State = txtState.Text.Trim();
        if (!string.IsNullOrEmpty(txtZipcode.Text.Trim()))
            ZipCode = txtZipcode.Text.Trim();
        if (!string.IsNullOrEmpty(txtDOB.Text.Trim()))
            DOB = txtDOB.Text.Trim();
        AreYou = rbYouAre.SelectedItem.Text.Trim();
        Language = Session["Language"].ToString();
        
        string RegValue = GetUniqueRegNo().Trim();
       
        if (!IsEmailAlreadyRegistered(EmailAddress))
        {

            SqlConnection cnn;
            string connectionString = GetSqlConnection();
            cnn = new SqlConnection(connectionString);
            using (SqlCommand command = new SqlCommand("spAddVaikomRegistration", cnn))
            {

                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(
    new SqlParameter("@RegValue", RegValue));
                command.Parameters.Add(
    new SqlParameter("@FirstName", FirstName));
                command.Parameters.Add(
                   new SqlParameter("@LastName", LastName));
                command.Parameters.Add(
                   new SqlParameter("@EmailAddress", EmailAddress));
                command.Parameters.Add(
                  new SqlParameter("@ContactNo", ContactNo));
                command.Parameters.Add(
                  new SqlParameter("@DOB", DOB));
                command.Parameters.Add(
                  new SqlParameter("@AreYou", AreYou));
                command.Parameters.Add(
                  new SqlParameter("@AddrLine1", AddrLine1));
                command.Parameters.Add(
                new SqlParameter("@Country", Country));
                command.Parameters.Add(
                 new SqlParameter("@City", City));
                command.Parameters.Add(
                 new SqlParameter("@State", State));
                command.Parameters.Add(
                 new SqlParameter("@ZipCode", ZipCode));
                command.Parameters.Add(
                new SqlParameter("@PhotoImage", string.Empty));
                command.Parameters.Add(
                new SqlParameter("@PostedDate", Utility.IndianTime));
                command.Parameters.Add(
                new SqlParameter("@SLanguage", Language));

                //command.Parameters.Add("@ID", SqlDbType.NVarChar, 50);
                //command.Parameters["@ID"].Direction = ParameterDirection.Output;
                int rowsAffected = command.ExecuteNonQuery();
                //RegID = Convert.ToString(command.Parameters["@ID"].Value);


            }
            cnn.Close();
            SendRegistrationMail(RegValue);
            InsertQuizLevels();
            
        
           

        }
        else
        {
            exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
           
            lblMesg.Text = "Your Email ID is already registered. Please register with another Email ID";

        }

            //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Your Email ID is already registered. Please register with another Email ID');</script>");
    }
    public void InsertQuizLevels()
    {
        string Language = string.Empty;
        string Levels = string.Empty;
        string RegID = string.Empty;
        string Quizno = string.Empty;
        string EmailID = string.Empty;
        string Phoneno = string.Empty;

        if (!string.IsNullOrEmpty(txtEmail.Text.Trim()))
            EmailID = txtEmail.Text.Trim();


        RegID = GetRegID(EmailID);


        Language = Session["Language"].ToString();
        Levels = "1";

        SqlConnection cnn;
        string connectionString = GetSqlConnection();
        cnn = new SqlConnection(connectionString);
        using (SqlCommand command = new SqlCommand("spAddVaikomQuizLevels", cnn))
        {

            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
                new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
              new SqlParameter("@SLanguage", Language));
            command.Parameters.Add(
              new SqlParameter("@Levels", Levels));
            command.Parameters.Add(
              new SqlParameter("@PostedDate", Utility.IndianTime));
            command.Parameters.Add(
              new SqlParameter("@Status", "InProgress"));
            command.Parameters.Add("@QuizNo", SqlDbType.NVarChar, 50);
            command.Parameters["@QuizNo"].Direction = ParameterDirection.Output;
            int rowsAffected = command.ExecuteNonQuery();
            Quizno = Convert.ToString(command.Parameters["@QuizNo"].Value);


        }
        cnn.Close();
        Response.Redirect("Quiz.aspx?RegID=" + RegID + "&QzNo=" + Quizno);

    }
    private string GetUniqueRegValue()
    {
        int maxSize = 6;
        int minSize = 5;
        char[] chars = new char[62];
        string a;
        //a = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890";
        a = "abc123defghi67jkl8mnop90qrstuv45wxyz";
        chars = a.ToCharArray();
        int size = maxSize;
        byte[] data = new byte[1];
        System.Security.Cryptography.RNGCryptoServiceProvider crypto = new System.Security.Cryptography.RNGCryptoServiceProvider();
        crypto.GetNonZeroBytes(data);
        size = maxSize;
        data = new byte[size];
        crypto.GetNonZeroBytes(data);
        StringBuilder result = new StringBuilder(size);
        foreach (byte b in data)
        { result.Append(chars[b % (chars.Length)]); }
        return result.ToString();
    }

    public string GetRegID(string EmailID)
    {
        string RegID = string.Empty;
        DataSet ds = ViewRegistration(EmailID);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            RegID = Convert.ToString(ds.Tables[0].Rows[0]["RegID"]);
        }
        return RegID;
    }

    public string GetUniqueRegNo()
    {

        string key = string.Empty;
        bool IsAvail = false;
        do
        {
            key = "VQ" + GetUniqueRegValue();
            DataSet ds = ViewUniqueRegistrationNo(key);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string regValue = ds.Tables[0].Rows[0]["RegID"].ToString().Trim();
                if (string.Equals(key.ToLower(), regValue.ToLower()))
                    IsAvail = true;

            }
            else
                IsAvail = false;
        } while (IsAvail == true);
        return key;
    }
    public void sendGodaddyMail(string Tomail, string subject, string body)
    {
        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("updates@pmu.edu");
            message.Subject = subject;
            message.To.Add(Tomail);
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.Send(message);
        }
        catch (Exception ex)
        {
        }
    }
    public bool IsEmailAlreadyRegistered(string EmailID)
    {
        bool IsAvail = false;
        DataSet ds = ViewRegistration(EmailID);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string regEmail = ds.Tables[0].Rows[0]["EmailAddress"].ToString().Trim();
            if (string.Equals(EmailID, regEmail))
                IsAvail = true;
        }
        return IsAvail;
    }
    public DataSet ViewRegistration(string EmailID)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spViewVaikomRegistratioByEmailID", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                                          new SqlParameter("@EmailID", EmailID));
                da.Fill(ds);


            }
            cnn.Close();

        }
        catch (Exception ex)
        {
        }
        return ds;
    }

    public bool IsRegValueAlreadyRegistered(string RegValue)
    {
        bool IsAvail = false;
        DataSet ds = ViewUniqueRegistrationNo(RegValue);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string regValue = ds.Tables[0].Rows[0]["RegID"].ToString().Trim();
            if (string.Equals(RegValue, regValue))
                IsAvail = true;
        }
        return IsAvail;
    }
    public DataSet ViewUniqueRegistrationNo(string RegValue)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spViewVaikomRegistrationNo", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                                          new SqlParameter("@RegID", RegValue));
                da.Fill(ds);


            }
            cnn.Close();

        }
        catch (Exception ex)
        {
        }
        return ds;
    }
    public void SendRegistrationMail(string RegID)
    {
        string firstName = string.Empty;
        string lastName = string.Empty;

        if (!string.IsNullOrEmpty(txtFirstName.Text) && !txtFirstName.Text.Equals("First Name"))
            firstName = txtFirstName.Text;
        if (!string.IsNullOrEmpty(txtLastName.Text) && !txtLastName.Text.Equals("Last Name"))
            lastName = txtLastName.Text;

        StringBuilder sbPost = new StringBuilder();
        string name = firstName.Trim() + " " + lastName;
        sbPost.Append("<table>");
        sbPost.Append("<tr><td>Hi:<b> " + name.Trim() + "</b></td></tr>");
        sbPost.Append("<tr><td>&nbsp;</td></tr>");
        sbPost.Append("<tr><td>Your registration is successful!</td></tr>");
        sbPost.Append("<tr><td>Your registration id is: <strong>" + RegID.Trim() + "</strong></td></tr>");
        sbPost.Append("<tr><td>Please  use this id for any future correspondence or for participating again in the quiz.</td></tr>");
        sbPost.Append("<tr><td>&nbsp;</td></tr>");
        sbPost.Append("<tr><td>All the best!</td></tr>");
        sbPost.Append("<tr><td>&nbsp;</td></tr>");
        sbPost.Append("<tr><td>Happy Quizzing!</td></tr>");
        sbPost.Append("<tr><td><b>Team Quizster</b></td></tr></table>");
        SendMails(txtEmail.Text.Trim(), "Vaikom Quizster - Registration Details", sbPost.ToString());

    }
    public void SendMails(string ToMail, string Subject, string body)
    {
        try
        {
            using (System.Net.Mail.MailMessage mm = new System.Net.Mail.MailMessage("Vaikom Quizster<updates@pmu.edu>", ToMail))
            {

                mm.Subject = Subject;
                mm.Body = body;               
                mm.IsBodyHtml = true;
                SmtpClient smtp = new SmtpClient();
                smtp.Host = "relay-hosting.secureserver.net";
                NetworkCredential NetworkCred = new NetworkCredential("updates@pmu.edu", "periyar2020");
                smtp.Credentials = NetworkCred;
                smtp.Port = 25;
                smtp.UseDefaultCredentials = true;
                smtp.EnableSsl = false;
                smtp.Send(mm);

            }
        }
        catch (Exception ex)
        {

        }

    }
    public string GetSqlConnection()
    {
        string connectionString = null;
        connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        return connectionString;
    }
    
}