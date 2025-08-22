using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class answerkey : System.Web.UI.Page
{
    string QuizNo = string.Empty;
    string RegID = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["RegID"] != null)
            RegID = Convert.ToString(Request.QueryString["RegID"]);
        if (Request.QueryString["QzNo"] != null)
            QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
        if (!string.IsNullOrEmpty(RegID) && !string.IsNullOrEmpty(QuizNo))
             BindDetails(QuizNo, RegID);
            ////else
            ////    Response.Redirect("periyarquizster.com");

            try
            {
                if (Request.QueryString["Lang"].ToString() != null)
                {
                    //lblLanguage.Value = Request.QueryString["Lang"].ToString();
                }
            }
            catch (Exception ex)
            {

            }
    }
    protected void btnScore_Click(object sender, EventArgs e)
    {
        Response.Redirect("quizscore.aspx?RegID=" + RegID + "&QzNo=" + QuizNo + "");
    }
    protected void rprQuiz_OnItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            //Reference the Repeater Item.
            RepeaterItem item = e.Item;

            //Reference the Controls.
            HiddenField hdnQuestionID = (HiddenField)item.FindControl("hdnQuestionsID");
            HiddenField hdnLanguage = (HiddenField)item.FindControl("hdnLanguage");
            HiddenField hdnLevelType = (HiddenField)item.FindControl("hdnLevelType");
            HiddenField hdnSelectedAns = (HiddenField)item.FindControl("hdnSelectedAns");
            HiddenField hdnCorrectAns = (HiddenField)item.FindControl("hdnCorrectAns");

           
            RadioButton rbOptionA = (RadioButton)item.FindControl("rbOptions1");
          
            RadioButton rbOptionB = (RadioButton)item.FindControl("rbOptions2");
           
            RadioButton rbOptionc = (RadioButton)item.FindControl("rbOptions3");
          
            RadioButton rbOptionD = (RadioButton)item.FindControl("rbOptions4");
          
            if (string.Equals(hdnSelectedAns.Value, hdnCorrectAns.Value,StringComparison.OrdinalIgnoreCase))
            {
                string ans = hdnCorrectAns.Value.Trim();
                if (string.Equals(ans, "a"))
                {
                    rbOptionA.Checked = true;
                    rbOptionA.GroupName = "question1";
                    rbOptionA.LabelAttributes.Add("class", "containerOne correctAnswer");


                }
                if (string.Equals(ans, "b"))
                {
                    rbOptionB.Checked = true;
                    rbOptionB.GroupName = "question1";
                    rbOptionB.LabelAttributes.Add("class", "containerOne correctAnswer");
                }
                if (string.Equals(ans, "c"))
                {
                    rbOptionc.Checked = true;
                    rbOptionc.GroupName = "question1";
                    rbOptionc.LabelAttributes.Add("class", "containerOne correctAnswer");
                }
                if (string.Equals(ans, "d"))
                {
                    rbOptionD.Checked = true;
                    rbOptionD.GroupName = "question1";
                    rbOptionD.LabelAttributes.Add("class", "containerOne correctAnswer");

                }
            }
            else
            {
                string Correctans = hdnCorrectAns.Value.Trim();
                string Selectedans = hdnSelectedAns.Value.Trim();
                if (string.Equals(Correctans, "a"))
                {
                    rbOptionA.Checked = true;
                    rbOptionA.GroupName = "question1";
                    rbOptionA.LabelAttributes.Add("class", "containerOne correctAnswer");
                }

                if (string.Equals(Correctans, "b"))
                {
                    rbOptionB.Checked = true;
                    rbOptionB.GroupName = "question1";
                    rbOptionB.LabelAttributes.Add("class", "containerOne correctAnswer");
                }

                if (string.Equals(Correctans, "c"))
                {
                    rbOptionc.Checked = true;
                    rbOptionc.GroupName = "question1";
                    rbOptionc.LabelAttributes.Add("class", "containerOne correctAnswer");
                }
                if (string.Equals(Correctans, "d"))
                {
                    rbOptionD.Checked = true;
                    rbOptionD.GroupName = "question1";
                    rbOptionD.LabelAttributes.Add("class", "containerOne correctAnswer");
                }
                if (string.Equals(Selectedans, "a"))
                {
                    rbOptionA.Checked = true;
                    rbOptionA.GroupName = "answer1";
                }
                if (string.Equals(Selectedans, "b"))
                {
                    rbOptionB.Checked = true;
                    rbOptionB.GroupName = "answer1";
                }
                if (string.Equals(Selectedans, "c"))
                {
                    rbOptionc.Checked = true;
                    rbOptionc.GroupName = "answer1";
                }
                if (string.Equals(Selectedans, "d"))
                {
                    rbOptionD.Checked = true;
                    rbOptionD.GroupName = "answer1";
                }
            }
        }
    }

    public void BindDetails(string Quizno, string RegID)
    {

        DataSet ds = ViewQuestionDetails(Quizno, RegID);
        rprQuiz.DataSource = ds;
        rprQuiz.DataBind();
        lblTotQuestion.Text = ds.Tables[0].Rows.Count.ToString();
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            lblTotQuestion.Text = Convert.ToString(ds.Tables[0].Rows.Count);
            lblLanguage.Text = Convert.ToString(ds.Tables[0].Rows[0]["Language"]);
            //lblLevels.Text = Convert.ToString(ds.Tables[0].Rows[0]["LevelType"]);
            foreach (RepeaterItem item in rprQuiz.Items)
            {
                HiddenField hdnQuestionID = (HiddenField)item.FindControl("hdnQuestionsID");
                HiddenField hdnLanguage = (HiddenField)item.FindControl("hdnLanguage");
                HiddenField hdnLevelType = (HiddenField)item.FindControl("hdnLevelType");
                HiddenField hdnSelectedAns = (HiddenField)item.FindControl("hdnSelectedAns");
                HiddenField hdnCorrectAns = (HiddenField)item.FindControl("hdnCorrectAns");

                if (!string.IsNullOrEmpty(hdnQuestionID.Value) && !string.IsNullOrEmpty(hdnLanguage.Value) && !string.IsNullOrEmpty(hdnLevelType.Value))
                {
                    DataSet dsquiz = ViewDetails(hdnLanguage.Value, hdnLevelType.Value, hdnQuestionID.Value);
                    if (dsquiz.Tables.Count > 0 && dsquiz.Tables[0].Rows.Count > 0)
                    {
                        Label lblQuestion = (Label)item.FindControl("lblQuestions");
                        lblQuestion.Text = Convert.ToString(dsquiz.Tables[0].Rows[0]["Questions"]);
                        RadioButton rbOptionA = (RadioButton)item.FindControl("rbOptions1");
                        rbOptionA.Text = Convert.ToString(dsquiz.Tables[0].Rows[0]["OptionsA"]);
                        RadioButton rbOptionB = (RadioButton)item.FindControl("rbOptions2");
                        rbOptionB.Text = Convert.ToString(dsquiz.Tables[0].Rows[0]["OptionsB"]);
                        RadioButton rbOptionc = (RadioButton)item.FindControl("rbOptions3");
                        rbOptionc.Text = Convert.ToString(dsquiz.Tables[0].Rows[0]["OptionsC"]);
                        RadioButton rbOptionD = (RadioButton)item.FindControl("rbOptions4");
                        rbOptionD.Text = Convert.ToString(dsquiz.Tables[0].Rows[0]["OptionsD"]);
                        //if (string.Equals(hdnSelectedAns.Value, hdnCorrectAns.Value))
                        //{
                        //    string ans = hdnCorrectAns.Value.Trim();
                        //    if (string.Equals(ans, "a"))
                        //        rbOptionA.Controls.Add(new LiteralControl("<img src=images/chb_yes.png></img>"));
                        //    if (string.Equals(ans, "b"))
                        //        ph2.Controls.Add(new LiteralControl("<img src=images/chb_yes.png></img>"));
                        //    if (string.Equals(ans, "c"))
                        //        ph3.Controls.Add(new LiteralControl("<img src=images/chb_yes.png></img>"));
                        //    if (string.Equals(ans, "d"))
                        //        ph4.Controls.Add(new LiteralControl("<img src=images/chb_yes.png></img>"));
                        //}


                    }
                }
            }
        }
    }

    //public DataSet Viewquiz(string Quizno, string RegID)
    //{
    //    DataSet dsLead = new DataSet();
    //    string connetionString = null;
    //    SqlConnection cnn;
    //    connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
    //    cnn = new SqlConnection(connetionString);
    //    //try
    //    //{
    //    cnn.Open();
    //    using (SqlCommand command = new SqlCommand("spViewQuizDetailsByID1", cnn))
    //    {
    //        command.CommandType = CommandType.StoredProcedure;
    //        SqlDataAdapter da = new SqlDataAdapter(command);
    //        command.Parameters.Add(
    //                                  new SqlParameter("@QuizNo", Quizno));
    //        command.Parameters.Add(
    //                                  new SqlParameter("@RegID", RegID));
    //        da.Fill(dsLead);


    //    }
    //    cnn.Close();

    //    //}
    //    //catch (Exception ex)
    //    //{
    //    //}
    //    return dsLead;
    //}
    //protected void rprQuiz_ItemCommand(object source, RepeaterCommandEventArgs e)
    //{

    //}
    public DataSet ViewQuestionDetails(string Quizno, string RegID)
    {

        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewVaikomQuizDetailsByID1", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(new SqlParameter("@QuizNo", Quizno));
            command.Parameters.Add(new SqlParameter("@RegID", RegID));
            da.Fill(ds);


        }
        cnn.Close();
        return ds;

    }


    public DataSet ViewDetails(string language, string levels, string QueNo)
    {
        DataSet dsLead = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        string stroredProcedure = string.Empty;
        if (string.Equals(language, "English"))
        {
    
                stroredProcedure = "spViewVaikomEngQuizByID";
       
        }

        else if (string.Equals(language, "Tamil"))
        {
  
                stroredProcedure = "spViewVaikomTamilQuizByID";

        }
        else if (string.Equals(language, "Malayalam"))
            stroredProcedure = "spViewVaikomMalayalamQuizByID";
        //try
        //{
        cnn.Open();
        using (SqlCommand command = new SqlCommand(stroredProcedure, cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@ID", QueNo));
            da.Fill(dsLead);


        }
        cnn.Close();

        //}
        //catch (Exception ex)
        //{
        //}
        return dsLead;
    }
}
