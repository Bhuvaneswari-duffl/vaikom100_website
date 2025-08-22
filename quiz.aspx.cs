using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class quiz : System.Web.UI.Page
{
    string QuizNo = string.Empty;
    string RegID = string.Empty;
    string Levels = string.Empty;
    string Language = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Language"] == null)
        {
            Response.Redirect("choose-language.aspx", false);
        }

        string ErrorMsg = string.Empty;
        if (Request.QueryString["RegID"] == null && Request.QueryString["QzNo"] == null)
            ErrorMsg = "Please do the regisration and select Quiz levels to take test";
        else if (Request.QueryString["RegID"] == null)
            ErrorMsg = "Url doesnt have RgistrationID";
        else if (Request.QueryString["QzNo"] == null)
            ErrorMsg = "Url doesnt have Quiz No";
        if (string.IsNullOrEmpty(ErrorMsg))
        {


            if (Request.QueryString["RegID"] != null)
            {
                RegID = Convert.ToString(Request.QueryString["RegID"]);
                lblRegID.Text = Convert.ToString(Request.QueryString["RegID"]);
                hdnRegID.Value = Convert.ToString(Request.QueryString["RegID"]);
            }
            if (Request.QueryString["QzNo"] != null)
            {
                QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
                //lblQuizNo.Text = Convert.ToString(Request.QueryString["QzNo"]);
                hdnQuizNo.Value = Convert.ToString(Request.QueryString["QzNo"]);
                GetQuizDetails(QuizNo, ref Levels, ref Language);
                
                lblLanguage.Text = Session["Language"].ToString();
            }
            bool IsquizTaken = false;
            IsquizTaken = IsQuizTakenAlready(QuizNo);
            
            if (!IsquizTaken)
            {
             
                if (Convert.ToString(Session["strttime"]) == "")
                {
                    
                    Label1.Text = System.DateTime.Now.ToString();
                    Session["strttime"] = System.DateTime.Now;
                    DateTime dtm = new DateTime();
                    dtm = System.DateTime.Now.AddMinutes(1);
                    statusid.Value = "3";
                }
                else
                {
                    if (Session["strttime"].ToString() != "")
                    {
                       
                        statusid.Value = "3";
                        DateTime dtm = new DateTime();
                        dtm = ((DateTime)Session["strttime"]).AddMinutes(1);
                        lefttime.Value = dtm.Subtract(DateTime.Now).Minutes.ToString() + ":" + dtm.Subtract(DateTime.Now).Seconds.ToString();
                        //Label2.Text = lefttime.Value.ToString();
                    }
                }



                if (!IsPostBack)
                {

                    if (Request.QueryString["action"] != null)
                    {

                    }
                  
                    BindQuiz(Language, Levels);
                }
            }
            else
            {
                Session["ErrorMessage"] = "Quiz taken already. Please select levels and retake the quiz";
                Response.Redirect("Error.aspx");
            }
        }
        else
        {
            Session["ErrorMessage"] = ErrorMsg.Trim();
            Response.Redirect("Error.aspx");
        }

        //try
        //{
        //    if (lblLanguage.Text.Equals("Tamil"))
        //    {

        //    }
        //}
        //catch (Exception ex)
        //{

        //}
    }
    public void BindQuiz(string Language, string Levels)
    {
        DataSet ds = new DataSet();
        DataView dv;
        lblTotQuestion.Text = "0";
        if (Session["DataList_ParentChild"] == null)
        {
            // if (string.Equals(Language, "Tamil"))
            // {
            //     DataSet dsChap1 = Viewquiz("", Language, Levels);
            //     Session["DataList_ParentChild"] = dsChap1.Tables[0].DefaultView;
            //     dv = (DataView)Session["DataList_ParentChild"];
            //     rprQuiz.DataSource = dv;
            //     rprQuiz.DataBind();
            //     lblTotQuestion.Text = dsChap1.Tables[0].Rows.Count.ToString();
            // }
            // else
            // {
                DataSet dsChap1 = Viewquiz("Vaikom", Language, Levels);
                DataSet dsChap8 = Viewquiz("Periyar", Language, Levels);
             
                ds.Merge(dsChap1);
                ds.Merge(dsChap8);
          
                Session["DataList_ParentChild"] = DataSetUtilitiesQuiz.RandomizeDataTable(ds.Tables[0]);
                dv = (DataView)Session["DataList_ParentChild"];
                rprQuiz.DataSource = dv;
                rprQuiz.DataBind();
                lblTotQuestion.Text = dv.Count.ToString();
            // }
        }
        else
        {
            if (Session["DataList_ParentChild"] != null)
            {
                dv = (DataView)Session["DataList_ParentChild"];
                rprQuiz.DataSource = dv;
                rprQuiz.DataBind();
                lblTotQuestion.Text = dv.Count.ToString();
            }
        }
       
        //DataView dv = DataSetUtilities.RandomizeDataTable(ds.Tables[0]);


    }
    //protected void Button1_Click(object sender, EventArgs e)
    //{
    //    if (Session["strttime"].ToString() == "")
    //    {
    //        Label1.Text = System.DateTime.Now.ToString();
    //        Session["strttime"] = System.DateTime.Now;
    //        DateTime dtm = new DateTime();
    //        dtm = System.DateTime.Now.AddMinutes(1);
    //        Label2.Text = dtm.ToString();
    //    }
    //    else
    //    {
    //        Label1.Text = ((DateTime)Session["strttime"]).ToString();
    //        DateTime dtm = new DateTime();
    //        dtm = ((DateTime)Session["strttime"]).AddMinutes(1);
    //        Label2.Text = dtm.ToString();
    //    }
    //    //Button1.Enabled = false;
    //    statusid.Value = "3";
    //}
    public DataSet Viewquiz(string chapter, string Language, string levels)
    {
        DataSet dsLead = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        string stroredProcedure = string.Empty;
        if (string.Equals(Language, "English"))
        {
            stroredProcedure = "spViewVaikomEnglishQuiz1";
            try
            {
                cnn.Open();
                using (SqlCommand command = new SqlCommand(stroredProcedure, cnn))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    SqlDataAdapter da = new SqlDataAdapter(command);
                    command.Parameters.Add(
                    new SqlParameter("@Chapter", chapter));
                    da.Fill(dsLead);


                }
                cnn.Close();

            }
            catch (Exception ex)
            {
            }
        }

        else if (string.Equals(Language, "Tamil"))
        {
            stroredProcedure = "spViewVaikomTamilQuiz";
            try
            {
                cnn.Open();
                using (SqlCommand command = new SqlCommand(stroredProcedure, cnn))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    SqlDataAdapter da = new SqlDataAdapter(command);
                    command.Parameters.Add(
                    new SqlParameter("@Chapter", chapter));
                    da.Fill(dsLead);


                }
                cnn.Close();

            }
            catch (Exception ex)
            {
            }
         
        }
        else if (string.Equals(Language, "Malayalam"))
        {
            stroredProcedure = "spViewVaikomMalayalamQuiz";
            try
            {
                cnn.Open();
                using (SqlCommand command = new SqlCommand(stroredProcedure, cnn))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    SqlDataAdapter da = new SqlDataAdapter(command);
                    command.Parameters.Add(
                    new SqlParameter("@Chapter", chapter));
                    da.Fill(dsLead);


                }
                cnn.Close();

            }
            catch (Exception ex)
            {
            }
        }
        return dsLead;
    }
    protected void btnFinish_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["RegID"] != null)
            RegID = Convert.ToString(Request.QueryString["RegID"]);
        if (Request.QueryString["QzNo"] != null)
            QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
        string levels = string.Empty;
        string Language = string.Empty;
        GetQuizDetails(QuizNo, ref levels, ref Language);
        if (!string.IsNullOrEmpty(RegID) && !string.IsNullOrEmpty(QuizNo))
        {
            string CorrectAnswer = string.Empty;
            string SelectedAnswer = string.Empty;
            string QuestionID = string.Empty;
            foreach (RepeaterItem ri in rprQuiz.Items)
            {
                CorrectAnswer = string.Empty;
                SelectedAnswer = string.Empty;
                QuestionID = string.Empty;
                RadioButton rdOptions1 = (RadioButton)ri.FindControl("rbOptions1");
                RadioButton rdOptions2 = (RadioButton)ri.FindControl("rbOptions2");
                RadioButton rdOptions3 = (RadioButton)ri.FindControl("rbOptions3");
                RadioButton rdOptions4 = (RadioButton)ri.FindControl("rbOptions4");
                HiddenField hdnCorrectAnswer = (HiddenField)ri.FindControl("hdnCorrectAns");
                HiddenField hdnQuestionNo = (HiddenField)ri.FindControl("hdnQuestionsID");
                if (rdOptions1.Checked)
                    SelectedAnswer = "a";
                if (rdOptions2.Checked)
                    SelectedAnswer = "b";
                if (rdOptions3.Checked)
                    SelectedAnswer = "c";
                if (rdOptions4.Checked)
                    SelectedAnswer = "d";
                if (!string.IsNullOrEmpty(hdnCorrectAnswer.Value))
                    CorrectAnswer = hdnCorrectAnswer.Value.ToString();
                if (!string.IsNullOrEmpty(hdnQuestionNo.Value))
                    QuestionID = hdnQuestionNo.Value.ToString();
                List<qzQuestions> lsQuestionss = new List<qzQuestions> {
            new qzQuestions{
                Quizno=QuizNo.Trim(),
                RegID=RegID.Trim(),
                QuestionID=QuestionID,
                SelectedAnswer=!string.IsNullOrEmpty(SelectedAnswer)?SelectedAnswer.ToLower().Trim():string.Empty,
                //CorrectAnswer=string.Equals(Language,"Tamil")?GetEngOptionForTamilAnswer(CorrectAnswer.Trim()):CorrectAnswer.Trim(),
                CorrectAnswer=CorrectAnswer.ToLower().Trim(),
                Language=!string.IsNullOrEmpty(Language)?Language.Trim():string.Empty,
                LevelType=!string.IsNullOrEmpty(levels)?levels:string.Empty

            }
             };
                Session["TimeTaken"] = Convert.ToString(hdntakentime.Value);
                int i = AddQuiz(lsQuestionss);

            }
            Session["DataList_ParentChild"] = null;
            Response.Redirect("quizscore.aspx?RegID=" + RegID + "&QzNo=" + QuizNo + "");
        }
    }
    public string GetEngOptionForTamilAnswer(string ans)
    {
        string option = string.Empty;
        if (string.Equals(ans, "அ"))
            option = "a";
        if (string.Equals(ans, "ஆ"))
            option = "b";
        if (string.Equals(ans, "இ"))
            option = "c";
        if (string.Equals(ans, "ஈ"))
            option = "d";
        return option;
    }
    public void GetQuizDetails(string Qzno, ref string levels, ref string Language)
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
            Language = Convert.ToString(ds.Tables[0].Rows[0]["Language"]);
        }
    }
    public bool IsQuizTakenAlready(string Qzno)
    {
        string Status = string.Empty;
        bool IsTaken = false;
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
            Status = Convert.ToString(ds.Tables[0].Rows[0]["Status"]);
            if (!string.IsNullOrEmpty(Status))
            {
                if (string.Equals(Status, "TimeUp") || string.Equals(Status, "Completed"))
                    IsTaken = true;
            }

        }
        return IsTaken;
    }
    public int AddQuiz(List<qzQuestions> LstQuiz)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        int rowsAffected = 0;
        try
        {
            if (LstQuiz != null && LstQuiz.Count > 0)
            {
                foreach (qzQuestions Que in LstQuiz)
                {
                    using (SqlCommand command = new SqlCommand("spAddVaikomQuiz", cnn))
                    {

                        cnn.Open();
                        command.CommandType = CommandType.StoredProcedure;
                        command.Parameters.Add(
     new SqlParameter("@Quizno", Que.Quizno));
                        command.Parameters.Add(
                           new SqlParameter("@RegID", Que.RegID));
                        command.Parameters.Add(
                           new SqlParameter("@QuestionID", Que.QuestionID));
                        command.Parameters.Add(
                          new SqlParameter("@SelectedAnswer", Que.SelectedAnswer));
                        command.Parameters.Add(
                          new SqlParameter("@CorrectAnswer", Que.CorrectAnswer));
                        command.Parameters.Add(
                          new SqlParameter("@Language", Que.Language));
                        command.Parameters.Add(
                          new SqlParameter("@LevelType", Que.LevelType));

                        rowsAffected = command.ExecuteNonQuery();

                    }
                    cnn.Close();
                }


            }
        }
        catch (Exception ex)
        {
        }
        return rowsAffected;
    }


     protected void btntimeup_Click(object sender, EventArgs e)
    {

        if (Request.QueryString["RegID"] != null)
            RegID = Convert.ToString(Request.QueryString["RegID"]);
        if (Request.QueryString["QzNo"] != null)
            QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
        string levels = string.Empty;
        string Language = string.Empty;
        GetQuizDetails(QuizNo, ref levels, ref Language);
        if (!string.IsNullOrEmpty(RegID) && !string.IsNullOrEmpty(QuizNo))
        {
            string CorrectAnswer = string.Empty;
            string SelectedAnswer = string.Empty;
            string QuestionID = string.Empty;
            foreach (RepeaterItem ri in rprQuiz.Items)
            {
                CorrectAnswer = string.Empty;
                SelectedAnswer = string.Empty;
                QuestionID = string.Empty;
                RadioButton rdOptions1 = (RadioButton)ri.FindControl("rbOptions1");
                RadioButton rdOptions2 = (RadioButton)ri.FindControl("rbOptions2");
                RadioButton rdOptions3 = (RadioButton)ri.FindControl("rbOptions3");
                RadioButton rdOptions4 = (RadioButton)ri.FindControl("rbOptions4");
                HiddenField hdnCorrectAnswer = (HiddenField)ri.FindControl("hdnCorrectAns");
                HiddenField hdnQuestionNo = (HiddenField)ri.FindControl("hdnQuestionsID");
                if (rdOptions1.Checked)
                    SelectedAnswer = "a";
                if (rdOptions2.Checked)
                    SelectedAnswer = "b";
                if (rdOptions3.Checked)
                    SelectedAnswer = "c";
                if (rdOptions4.Checked)
                    SelectedAnswer = "d";
                if (!string.IsNullOrEmpty(hdnCorrectAnswer.Value))
                    CorrectAnswer = hdnCorrectAnswer.Value.ToString();
                if (!string.IsNullOrEmpty(hdnQuestionNo.Value))
                    QuestionID = hdnQuestionNo.Value.ToString();
                List<qzQuestions> lsQuestionss = new List<qzQuestions> {
            new qzQuestions{
                Quizno=QuizNo.Trim(),
                RegID=RegID.Trim(),
                QuestionID=QuestionID,
                SelectedAnswer=!string.IsNullOrEmpty(SelectedAnswer)?SelectedAnswer.ToLower().Trim():string.Empty,
                //CorrectAnswer=string.Equals(Language,"Tamil")?GetEngOptionForTamilAnswer(CorrectAnswer.Trim()):CorrectAnswer.Trim(),
                CorrectAnswer=CorrectAnswer.ToLower().Trim(),
                Language=!string.IsNullOrEmpty(Language)?Language.Trim():string.Empty,
                LevelType=!string.IsNullOrEmpty(levels)?levels:string.Empty

            }
             };
                Session["TimeTaken"] = Convert.ToString(hdntakentime.Value);
                int i = AddQuiz(lsQuestionss);

            }
            Session["DataList_ParentChild"] = null;
            Response.Redirect("quizscore.aspx?RegID=" + RegID + "&QzNo=" + QuizNo + "");
        }
    }
}
public static class DataSetUtilitiesQuiz
{

    static Random _rand = new Random();



    public static DataView RandomizeDataTable(DataTable dt)
    {

        // Create array of indices and populate with ordinal values

        int[] indices = new int[dt.Rows.Count];

        for (int i = 0; i < indices.Length; i++)

            indices[i] = i;



        // Knuth-Fisher-Yates shuffle indices randomly

        for (int i = indices.Length - 1; i > 0; i--)
        {

            int n = _rand.Next(i + 1);

            int tmp = indices[i];

            indices[i] = indices[n];

            indices[n] = tmp;

        }



        // Add new column to data table (if it's not there already)

        // to store shuffle index

        if (dt.Columns["rndSortId"] == null)

            dt.Columns.Add(new DataColumn("rndSortId", typeof(int)));

        int rndSortColIdx = dt.Columns["rndSortId"].Ordinal;

        for (int i = 0; i < dt.Rows.Count; i++)

            dt.Rows[i][rndSortColIdx] = indices[i];



        DataView dv = new DataView(dt);

        dv.Sort = "rndSortId";

        return dv;

    }

}
public class qzQuestions
{
    public int Sno { get; set; }
    public string Quizno { get; set; }
    public string RegID { get; set; }
    public string QuestionID { get; set; }
    public string SelectedAnswer { get; set; }
    public string CorrectAnswer { get; set; }
    public string Language { get; set; }
    public string LevelType { get; set; }

}