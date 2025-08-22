using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.IO;

public partial class quizscore : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        BindScoreDetails();
    }
    
    public void BindScoreDetails()
    {
        string RegID = string.Empty;
        string QuizNo = string.Empty;
        if (Request.QueryString["RegID"] != null)
        {

            RegID = Convert.ToString(Request.QueryString["RegID"]);
        }
        if (Request.QueryString["QzNo"] != null)
        {
            QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
            //lblQuizNo.Text = QuizNo.Trim();
        }
        string levels = string.Empty;
        string language = string.Empty;
        GetQuizDetails(QuizNo, ref levels, ref language);

        DataSet ds = ViewScore(RegID, QuizNo);
        //int noOfQuestions = GetTotalNoOfQuetsions(language, levels);
        int noOfQuestions = GetTotalNoOfQuetsions1(RegID, QuizNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            int WrongAnsCount = 0;
            int CorrectAnsCount = 0;
            GetCount(RegID, QuizNo, ref WrongAnsCount, ref CorrectAnsCount);

            lblNoOfQuestion.Text = Convert.ToString(noOfQuestions);// +" Questions";
            lblNoOfQuestionAttempted.Text = GetAttemptedQuestion(RegID, QuizNo);
            double score = Convert.ToDouble(GetScore(RegID, QuizNo, noOfQuestions));
            //double score = Convert.ToDouble(ds.Tables[0].Rows[0]["Score"].ToString().Replace("%", "").Trim());
            //lblScore.Text = Convert.ToString(ds.Tables[0].Rows[0]["Score"]);//+ " " + ShowMessage(score);
            lblWrongAns.Text = Convert.ToString(WrongAnsCount);
            lblCorrectAns.Text = Convert.ToString(CorrectAnsCount);
            StringBuilder sb = new StringBuilder();
            sb.Append("<div class='dynamic-pie__chart' data-percentage='" + score + "'>");
            sb.Append("<div class='dynamic-pie__percentage'>%</div>");
            sb.Append("<div class='dynamic-pie__completed'></div></div>");
            phScrore.Controls.Add(new LiteralControl(sb.ToString()));
            if (score > 0)
            {
                btnViewCertificate.Visible = true;
            }
        }
        else
        {
            int WrongAnsCount = 0;
            int CorrectAnsCount = 0;

            lblNoOfQuestion.Text = Convert.ToString(noOfQuestions);// +" Questions"; 
            lblNoOfQuestionAttempted.Text = GetAttemptedQuestion(RegID, QuizNo);
            double score = Convert.ToDouble(GetScore(RegID, QuizNo, noOfQuestions));
            GetCount(RegID, QuizNo, ref WrongAnsCount, ref CorrectAnsCount);
            lblWrongAns.Text = Convert.ToString(WrongAnsCount);
            lblCorrectAns.Text = Convert.ToString(CorrectAnsCount);
            //lblTestTaken.Text = DateTime.Now.ToString();
            string stTotalTimeTaken = string.Empty;
            if (Convert.ToString(Session["TimeTaken"]) != "")
                stTotalTimeTaken = Convert.ToString(Session["TimeTaken"]);
            InsertScore(RegID, QuizNo, stTotalTimeTaken, score);
            UpdateQuizLevels(RegID, QuizNo);
            Session["strttime"] = "";
            StringBuilder sb = new StringBuilder();
            sb.Append("<div class='dynamic-pie__chart' data-percentage='" + score + "'>");
            sb.Append("<div class='dynamic-pie__percentage'>%</div>");
            sb.Append("<div class='dynamic-pie__completed'></div></div>");
            phScrore.Controls.Add(new LiteralControl(sb.ToString()));

            if(score>0)
            {
                btnViewCertificate.Visible = true;
            }
        }
    }
    public void GetCount(string RegID, string QuizNo, ref int WrongAnsCount, ref int CorrectAnsCount)
    {

        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomQuizDetailsByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", QuizNo));
            da.Fill(ds);


        }
        cnn.Close();
        string selectedAns = string.Empty;
        string CorrectAnswer = string.Empty;
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                selectedAns = Convert.ToString(ds.Tables[0].Rows[i]["SelectedAnswer"]);
                CorrectAnswer = Convert.ToString(ds.Tables[0].Rows[i]["CorrectAnswer"]);
                if (!string.IsNullOrEmpty(selectedAns) && !string.Equals(selectedAns.Trim(), CorrectAnswer.Trim(),StringComparison.OrdinalIgnoreCase))
                    WrongAnsCount++;
                if (!string.IsNullOrEmpty(selectedAns) && string.Equals(selectedAns.Trim(), CorrectAnswer.Trim(), StringComparison.OrdinalIgnoreCase))
                    CorrectAnsCount++;
            }
        }


    }
    public void InsertScore(string RegID, string QuizNo, string TimeTaken, double Score)
    {

        SqlConnection cnn;
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connectionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spAddVaikomScore", cnn))
        {

           
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
                new SqlParameter("@QuizNo", QuizNo));
            command.Parameters.Add(
              new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
              new SqlParameter("@Score", Score.ToString()));
            command.Parameters.Add(
              new SqlParameter("@TimeTaken", TimeTaken));
            command.Parameters.Add(
              new SqlParameter("@TakenDate", DateTime.Now));
            command.Parameters.Add(
              new SqlParameter("@Status", "Completed"));
            int rowsAffected = command.ExecuteNonQuery();

        }
        cnn.Close();


    }

    public void UpdateQuizLevels(string RegID, string QuizNo)
    {

        SqlConnection cnn;
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connectionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spUpdateVaikomQuizLevels", cnn))
        {

          
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
                new SqlParameter("@QuizNo", QuizNo));
            command.Parameters.Add(
              new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
              new SqlParameter("@Status", "Completed"));
            int rowsAffected = command.ExecuteNonQuery();

        }
        cnn.Close();


    }
    public void GetQuizDetails(string Qzno, ref string levels, ref string language)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomQuizLevelsByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", Qzno));
            da.Fill(ds);


        }
        cnn.Close();
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            levels = Convert.ToString(ds.Tables[0].Rows[0]["Levels"]);
            language = Convert.ToString(ds.Tables[0].Rows[0]["Language"]);
        }
    }
    public DataSet ViewScore(string RegID, string QuizNo)
    {

        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomScoreByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", QuizNo));
            da.Fill(ds);


        }
        cnn.Close();
        return ds;
    }
    public DataSet ViewTotalNoOfQuestions(string RegID, string QuizNo)
    {

        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomTotalNoOfQuestions", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@RegId", RegID));
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", QuizNo));
            da.Fill(ds);


        }
        cnn.Close();
        return ds;
    }
    public string GetAttemptedQuestion(string RegID, string QuizNo)
    {
        int count = 0;
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomQuizDetailsByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", QuizNo));
            da.Fill(ds);


        }
        cnn.Close();
        string selectedAns = string.Empty;
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                selectedAns = Convert.ToString(ds.Tables[0].Rows[i]["SelectedAnswer"]);
                if (!string.IsNullOrEmpty(selectedAns))
                    count++;
            }
        }
        return count.ToString();
    }
    public string GetScore(string RegID, string QuizNo, int noOfQuestions)
    {
        int score = 0;
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomQuizDetailsByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
                                      new SqlParameter("@QuizNo", QuizNo));
            da.Fill(ds);


        }
        cnn.Close();
        string selectedAns = string.Empty;
        string CorrectAnswer = string.Empty;
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                selectedAns = Convert.ToString(ds.Tables[0].Rows[i]["SelectedAnswer"]);
                CorrectAnswer = Convert.ToString(ds.Tables[0].Rows[i]["CorrectAnswer"]);
                if (!string.IsNullOrEmpty(selectedAns) && !string.IsNullOrEmpty(CorrectAnswer) && string.Equals(selectedAns.Trim(), CorrectAnswer.Trim(),StringComparison.OrdinalIgnoreCase))
                    score++;
            }
        }
        double dbl = double.Parse(score.ToString()) / double.Parse(noOfQuestions.ToString());
        double per = Math.Round(dbl * 100, 0);
        return per.ToString();
    }
    public int GetTotalNoOfQuetsions(string language, string levels)
    {
        int noofquestions = 0;
        if (string.Equals(language, "English") && string.Equals(levels, "Level 1"))
            noofquestions = 50;
        else if (string.Equals(language, "French") && string.Equals(levels, "Level 1"))
            noofquestions = 50;
        else if (string.Equals(language, "Tamil"))
        {
            if (string.Equals(levels, "Level 1"))
                noofquestions = 50;
            if (string.Equals(levels, "Level 2"))
                noofquestions = 50;
        }
        return noofquestions;
    }
    public int GetTotalNoOfQuetsions1(string ReqgId, string QuizNo)
    {
        int noofquestions = 0;
        DataSet ds = ViewTotalNoOfQuestions(ReqgId, QuizNo);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            noofquestions = Convert.ToInt32(ds.Tables[0].Rows[0]["TotalNoOfQuestions"]);
        }
        return noofquestions;
    }
    public string ShowMessage(double score)
    {
        string Msg = string.Empty;
        if (score >= 1 && score <= 25)
            Msg = "Poor";
        else if (score >= 26 && score <= 40)
            Msg = "Can do Better";
        else if (score >= 40 && score <= 60)
            Msg = "Good";
        else if (score >= 60 && score <= 80)
            Msg = "Fair";
        else if (score >= 80 && score <= 100)
            Msg = "Excellent";
        return Msg;
    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        Response.Redirect("Registrationform.aspx");
    }
    protected void btnReview_Click(object sender, EventArgs e)
    {
        string RegID = string.Empty;
        string QuizNo = string.Empty;
        if (Request.QueryString["RegID"] != null)
            RegID = Convert.ToString(Request.QueryString["RegID"]);
        if (Request.QueryString["QzNo"] != null)
            QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
        Response.Redirect("answerkey.aspx?RegID=" + RegID + "&QzNo=" + QuizNo);
    }
    protected void btnViewCertificate_Click(object sender, EventArgs e)
    {
        string RegID = string.Empty;
        if (Request.QueryString["RegID"] != null)
            RegID = Convert.ToString(Request.QueryString["RegID"]);
       // Session["RegID"] = RegID.Trim();
        Response.Redirect("certificate/?RegID="+ RegID);
    }
   
}
