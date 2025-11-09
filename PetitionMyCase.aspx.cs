using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class PetitionMyCase : System.Web.UI.Page
{
    DbConnection con = new DbConnection();
    DbConnection ob = new DbConnection();
    DbConnection ob1 = new DbConnection();
    SqlDataReader dr;
    DataSet ds = new DataSet();
    string str;
    public static string id;
    public static string fpath = "", s = "", mode = "", str1 = "", pp = "";
    public int CurrentPageIndex
    {
        get
        {
            if (ViewState["pg"] == null)
                return 0;
            else
                return Convert.ToInt16(ViewState["pg"]);
        }
        set
        {
            ViewState["pg"] = value;
        }
    }
    int pg = 0;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["petuname"] != null)
        {
            string u = Session["petuname"].ToString();
            BindData(u); // ✅ Always bind data on every request
        }
    }

    protected void DataList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        id = DataList2.DataKeys[DataList2.SelectedIndex].ToString();
        ob.dr = ob.ret_dr("select uploaddetails from casedetails where caseid=" + id + "");
        if (ob.dr.Read())
        {
            pp = ob.dr[0].ToString();
        }
        DownloadFile(pp, true);
    }
    protected void BindData(string user)
    {
        CurrentPageIndex = 0;
        ds.Tables.Clear();


        PagedDataSource pgd = new PagedDataSource();
        // string cmdstr = "select * from "+tvalue+" where hpuname='" +user + "' and huname='"+Session["huname"].ToString()+"'";
        string cmdstr = "select * from casedetails where petuname='" + user + "'";

        //  string str = "select * from design";
        ds = con.ret_ds(cmdstr);
        pgd.DataSource = ds.Tables[0].DefaultView;
        pgd.CurrentPageIndex = CurrentPageIndex;
        pgd.AllowPaging = true;
        pgd.PageSize = 12;
        // LinkButton1.Enabled = !(pgd.IsLastPage);
        // LinkButton2.Enabled = !(pgd.IsFirstPage);

        DataList2.DataSource = pgd;
        DataList2.DataBind();
    }
    public void DownloadFile(string fname, bool forceDownload)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(fname))
            {
                Response.Write("File path is missing.");
                return;
            }

            string path = Server.MapPath(fname);

            if (!File.Exists(path))
            {
                Response.Write("File not found on server: " + path);
                return;
            }

            string name = Path.GetFileName(path);
            string ext = Path.GetExtension(path).ToLower();
            string type = "";

            switch (ext)
            {
                case ".htm":
                case ".html":
                    type = "text/html"; break;
                case ".txt":
                    type = "text/plain"; break;
                case ".doc":
                case ".docx":
                case ".rtf":
                    type = "application/msword"; break;
                case ".pdf":
                    type = "application/pdf"; break;
                default:
                    type = "application/octet-stream"; break;
            }

            if (forceDownload)
            {
                Response.AppendHeader("Content-Disposition", "attachment; filename=" + name);
            }

            Response.ContentType = type;
            Response.WriteFile(path);
            Response.Flush();
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }
        catch (Exception ex)
        {
            Response.Write("Download error: " + ex.Message);
        }
    }

       
    
    public void path(string s)
    {
        DataSet ds = new DataSet();
        ds = docpath(s);
        if (ds != null)
        {
            fpath = ds.Tables[0].Rows[0][0].ToString();
        }
    }
    public DataSet docpath(string uid)
    {
        DataSet ds = new DataSet();
        try
        {

            str1 = "select uploaddetails from casedetails where caseid=" + uid + "";
            ds = ob1.ret_ds(str);

            if (ds.Tables[0].Rows.Count > 0)
            {
                return ds;
            }
            else
            {
                return null;
            }
        }
        catch (Exception ex)
        {
            return null;
        }

    }
}