using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AssistantUploadDocument : System.Web.UI.Page
{

    DbConnection ob = new DbConnection();
    DbConnection ob1 = new DbConnection();
    public static string document2 = "", document3 = "", document4 = "", document21 = "", document31 = "", document41 = "", document411 = "", document22 = "", document32 = "", document42 = "", document23 = "", document33 = "", document43 = "", document211 = "", document311 = "", asuname = "", aduname = "";
    public static string docid = "";
    protected void Page_Load(object sender, EventArgs e)
    {
       // Session["asuname"] = "chinthu";

        TextBox6.Text = DateTime.Now.ToShortDateString();
        asuname = Session["asuname"].ToString();
        ob.dr = ob.ret_dr("select aduname from assistant where username='"+asuname+"'");
        if (ob.dr.Read())
        {
            aduname =ob.dr[0].ToString();
        }
        // Session["huname"] = "cosmo123";
        //  Label1.Text = aduname;
        TextBox16.Text = aduname.ToString();
        if (!IsPostBack)
        {
            DropDownList4.Items.Insert(0, new ListItem("SELECT", "0"));
            getgrid();
        }
        docid = getid().ToString();
        TextBox1.Text = docid;
    }
    public int getid()
    {
        int c = 0;
        ob.dr = ob.ret_dr("select isnull(max(docid),900)+1 from document");
        if (ob.dr.Read())
        {
            c = Convert.ToInt32(ob.dr[0].ToString());
        }
        return c;
    }
    public void getgrid()
    {
        ob.dr = ob.ret_dr("select distinct caseid from hearing where (petadvuname='" + aduname + "' and (cstatus='Active')) or  (respadvuname='" + aduname + "' and (cstatus='Active'))");
        while (ob.dr.Read())
        {
            DropDownList4.Items.Add(ob.dr[0].ToString());

        }
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        if (TextBox1.Text == "" || TextBox14.Text == "" || TextBox4.Text == "")
        {
            Label11.Visible = true;
            Label11.ForeColor = System.Drawing.Color.Red;
            Label11.Text = "Please Enter all fields correctly!";
        }
        else
        {


            document411 = "document/" + document311;

            if (!ob.dr.Read())
            {

                string str11 = "insert into document values(" + docid + "," + DropDownList4.SelectedItem.ToString() + ",'" + TextBox11.Text + "','" + TextBox15.Text + "','" + TextBox16.Text + "','" + TextBox4.Text + "','" + TextBox14.Text + "','" + document411 + "','" + TextBox6.Text + "','" + asuname + "',0)";
                ob.exec(str11);

                Label11.ForeColor = System.Drawing.Color.Green;
                Label11.Text = "Data stored successfully !";
                TextBox1.Text = "";



                TextBox14.Text = "";

                TextBox6.Text = DateTime.Now.ToString();

                docid = getid().ToString();
                Label11.Visible = true;
                Label11.Text = "Document Uploaded Successfully";


            }
            else
            {
                Label11.Visible = true;
                Label11.Text = "Failure Transcation!";
            }
        }
    }

    protected void DropDownList4_SelectedIndexChanged(object sender, EventArgs e)
    {
        ob.dr = ob.ret_dr("select * from casedetails where caseid='" + DropDownList4.SelectedItem.ToString() + "'");
        if (ob.dr.Read())
        {
            //TextBox1.Text = ob.dr[0].ToString();
            TextBox11.Text = ob.dr[3].ToString();
            TextBox15.Text = ob.dr[11].ToString();



        }
        else
        {
            Label11.Visible = true;
            Label11.Text = "No Petition available in this Police station ";
        }
    }

    protected void FileUpload1_Load(object sender, EventArgs e)
    {
        try
        {
            document211 = Server.MapPath("~/document/" + "/");
            if (!Directory.Exists(document211))
                Directory.CreateDirectory(document211);
            if (FileUpload1.HasFile)
            {
                try
                {
                    // document2 = document2 + FileUpload1.FileName.Trim(' ');
                    string extension = Path.GetExtension(FileUpload1.PostedFile.FileName);
                    FileUpload1.SaveAs(document211 + docid + extension);
                    document311 = docid + extension;
                }
                catch (Exception ex)
                { }

            }
        }
        catch (Exception ex)
        {
        }
    }

    protected void Button2_Click(object sender, EventArgs e)
    {

    }
}