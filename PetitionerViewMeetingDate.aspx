<%@ Page Title="" Language="C#" MasterPageFile="~/PetitionerMasterPage2.master" AutoEventWireup="true" CodeFile="PetitionerViewMeetingDate.aspx.cs" Inherits="PetitionerViewMeetingDate" %>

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
                                                                    
                                </div><!-- /.box-header -->
                                 
                                <div class="box-body table-responsive">
                                
                            <h3 class="box-title">Client View Meeting  </h3>  
                                           <asp:DataList ID="DataList1" runat="server" DataKeyField="Petitionid" >
            <HeaderTemplate>
               <table class="table table-bordered table-striped">
                  <tr>
                     <th>
                       File ID
                     </th>
                     <th>
                        Client
                     </th>
                     <th>
                        Registered Date
                     </th>
                      <th>
                       Police Station
                     </th>
                     <th>
                       Advocate 
                     </th>
                     <th>
                       Meeting Date 
                     </th>
                     
                    
                  </tr>
                 
            </HeaderTemplate>
            <ItemTemplate>
           
               <tr >
               <td>
                 <%# Eval("Petitionid")%>
               </td>
               <td>
                <%# Eval("puname")%>
               </td>
               <td>
                <%# Eval("pdate")%> 
               </td>
               <td>
                <%# Eval("pstation")%>
               </td>
               
                <td>
                <%# Eval("aduname")%>
               </td>
               <td>
                <%# Eval("appdate")%>
               </td>
               
                             
           
            </tr>
       
         </ItemTemplate>
       
</asp:DataList>
                                       
                                   
                                     
                                </div><!-- /.box-body -->
                               
                            </div><!-- /.box -->
                        </div>
                    </div>

                </section><!-- /.content -->
</asp:Content>

