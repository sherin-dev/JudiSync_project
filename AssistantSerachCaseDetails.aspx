<%@ Page Title="" Language="C#" MasterPageFile="~/AssistantMasterPage2.master" AutoEventWireup="true" CodeFile="AssistantSerachCaseDetails.aspx.cs" Inherits="AssistantSerachCaseDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                      <section class="content">
                  <div class="row">
                      <div class="col-xs-12">
                          <%--<div class="box">
                              <div class="box-header">
                              </div><!-- /.box-header -->
                              <!-- /.box-body -->
                          </div><!-- /.box -->--%>
                          
                          <div class="box">
                           
                              <div class="box-body table-responsive">
                              
                      
                                          <div>
                                              <h3 class="box-title">Search Case Details</h3>  
 <br />
                                              <div style="Width:1000px;text-align:left;padding-left: 10px;">
   
        <asp:Label ID="Label3" runat="server" Text="Search Case:" Font-Bold="True" 
           Font-Names="Arial" Font-Size="Medium"></asp:Label>
      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br />
                                                  <br />
                                                  &nbsp;<asp:TextBox ID="TextBox1" runat="server" Height="49px" Width="747px" TextMode="MultiLine"></asp:TextBox> &nbsp;&nbsp;&nbsp;                                            <asp:Button 
         ID="Button1" runat="server" class="btn btn-primary w-md" Height="52px" Text="Search" onclick="Button1_Click"  
Width="170px" />
                                                  <br />
                                                    <br />
                                                  <asp:Label ID="Label12" runat="server"></asp:Label>
                                                  <br />
                                                  <br />
                                                  <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="Medium">Bailable</asp:Label>  
                                                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                  <asp:Label ID="Label13" runat="server" Font-Bold="True" Font-Size="Medium">Court</asp:Label>  
                                                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                  <asp:Label ID="Label14" runat="server" Font-Bold="True" Font-Size="Medium">Punishment</asp:Label>  
                                                  <br />
                                                  <asp:ListBox ID="ListBox2" runat="server" Height="243px" Width="352px"></asp:ListBox>&nbsp;&nbsp;
                                                  <asp:ListBox ID="ListBox3" runat="server" Height="241px" Width="309px"></asp:ListBox>&nbsp;&nbsp;
                                                  <asp:ListBox ID="ListBox4" runat="server" Height="239px" Width="283px"></asp:ListBox>&nbsp;&nbsp;
                                                 
                                                  <br />
                                                  <br />
                                                  <asp:Label ID="Label15" runat="server" Font-Bold="True" Font-Size="Medium">Similarity Accuracy</asp:Label>  
                                                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                  <asp:Label ID="Label16" runat="server" Font-Bold="True" Font-Size="Medium">Link</asp:Label>  
                                                  <br />
                                                  <asp:ListBox ID="ListBox5" runat="server" Height="237px" Width="350px"></asp:ListBox>&nbsp;&nbsp;
                                                  <asp:ListBox ID="ListBox6" runat="server" Height="237px" Width="519px" AutoPostBack="True" OnSelectedIndexChanged="ListBox6_SelectedIndexChanged"></asp:ListBox>&nbsp;&nbsp;
                                                  <br />
                                                  <br />
                                                  <br />
     
                                                 
       <asp:Label ID="Label11" runat="server" Visible="False"></asp:Label>
        </div>
  </div>
                                     
                                 
                                   
                              </div><!-- /.box-body -->
                             
                          </div><!-- /.box -->
                      </div>
                  </div>

              </section><!-- /.content -->
</asp:Content>

