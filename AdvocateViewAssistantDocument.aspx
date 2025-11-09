<%@ Page Title="" Language="C#" MasterPageFile="~/AdvocateMasterPage.master" AutoEventWireup="true" CodeFile="AdvocateViewAssistantDocument.aspx.cs" Inherits="AdvocateViewAssistantDocument" %>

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
                                <div class="box-header">
                                    <h3 class="box-title">Admin View Evidence</h3>                                    
                                </div><!-- /.box-header -->
                                 
                                <div class="box-body table-responsive">
                                 <br />
                                  <br />
                                   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label1" 
             runat="server" Text="Case ID" Font-Names="Arial" Font-Size="Medium"></asp:Label> &nbsp;&nbsp;&nbsp;&nbsp;
      <asp:TextBox ID="TextBox3" runat="server" Height="26px" Width="225px" ></asp:TextBox> &nbsp;&nbsp;<asp:Button 
                 ID="Button1" runat="server" class="btn btn-primary w-md" Height="32px" Text="Search" onclick="Button1_Click"  
        Width="110px"/> 
        <br />
         <br />
                            

                                <asp:DataList ID="DataList1" runat="server" OnEditCommand="DataList1_EditCommand"      
        OnCancelCommand="DataList1_CancelCommand" DataKeyField="docid" onselectedindexchanged="DataList1_SelectedIndexChanged" >
            <HeaderTemplate>
               <table class="table table-bordered table-striped">
                  <tr>
                     <th>
                       Document ID
                     </th>
                     <th>
                        Case ID
                     </th>
                     <th>
                        firno
                     </th>
                     <th>
                       Petitioner Username
                     </th>
                     <th>
                       Petitioner Advocate
                     </th>
                     <th>
                       Document Type
                     </th>
                     <th>
                         Date
                     </th>
                       <th>
                         Assistant Username
                     </th>
                      <th>
                        Attachment
                     </th>
                      
                  </tr>
                 
            </HeaderTemplate>
            <ItemTemplate>
           
               <tr >
               <td>
                 <%# Eval("docid")%>
               </td>
               <td>
                <%# Eval("caseid")%>
               </td>
               <td>
                <%# Eval("firno")%> 
               </td>
               <td>
                <%# Eval("petuname")%>
               </td>
               <td>
                <%# Eval("petadvuname")%>
               </td>
                <td>
                <%# Eval("doctype")%>
               </td>
               <td>
                <%# Eval("docdate")%>
               </td>
                    <td>
                  <%# Eval("asuname")%>
                 </td>
                 
               <td>
               <asp:Button class="btn btn-info" ID="btn1" runat="server" CommandName="Select"  Text="Download" /> 
               </td>
                             
               
            </tr>
       
         </ItemTemplate>
       
</asp:DataList>
                           </div>           
                                </div>
                        </div>
                    </div>

                </section><!-- /.content -->
</asp:Content>

