<%@ Page Title="Page Title" Language="C#" MasterPageFile="~/AdvocateMasterPage.master" AutoEventWireup="true" CodeFile="AdvocateHomepage1.aspx.cs" Inherits="AdvocateHomepage1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                    <section class="content">
                    <div class="row">
                        <div class="col-xs-12">
                            
                            
                            <div class="box">
                                <div class="box-header">
                                    <h3 class="box-title">Advocate Details</h3>                                    
                                </div><!-- /.box-header -->
                                 
                                <div class="box-body table-responsive">
                                
                          <div>

        <asp:DataList ID="DataList1" runat="server" Font-Names="Verdana" Font-Size="Small" GridLines="Both"  Width="600px">

           <%-- <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />--%>

            <%--<HeaderStyle BackColor="#333333" Font-Bold="True" Font-Size="Large" ForeColor="White"

                HorizontalAlign="Center" VerticalAlign="Middle" />--%>

          <%--  <HeaderTemplate>

                Hospital Details</HeaderTemplate>
--%>
            <ItemStyle BackColor="White" ForeColor="Black"  Font-Names="Verdana" Font-Size="Small" />

            <ItemTemplate>
           
               <%-- <asp:Image ID="imgEmp" runat="server" Width="200px" Height="200px" ImageUrl='<%# Bind("uphoto") %>' style="padding-left:40px"/><br />
                 <br />
                 <br />--%>
                 <b>Advocate  ID:</b>

                <asp:Label ID="Label5" runat="server" Text='<%# Bind("adid") %>' ></asp:Label>

                <br />
                 <br />
                 <b>Advocate Code:</b>

                <asp:Label ID="Label11" runat="server" Text='<%# Bind("adcode") %>' ></asp:Label>

                <br />
                 <br />
                <b>Advocate  Name:</b>

                <asp:Label ID="lblCName" runat="server" Text='<%# Bind("name") %>' ></asp:Label>  

                <br />
                 <br />
                 <b>Specialization:</b>

                <asp:Label ID="Label3" runat="server" Text='<%# Bind("adtype") %>' ></asp:Label>  

                <br />
                 <br />
                <b>Gender:</b>

                <asp:Label ID="lblName" runat="server" Text='<%# Bind("gender") %>'></asp:Label>

                <br />
                 <br />
               <b> Date of Birth:</b>

                <asp:Label ID="lblCity" runat="server" Text=' <%# Bind("dob") %>'></asp:Label>

                <br />
                 <br />
                  <b>Address:</b>

                <asp:Label ID="Label4" runat="server" Text='<%# Bind("address") %>'></asp:Label>

                <br />
                 <br />

                <b>Mobile No:</b>

                <asp:Label ID="lblCountry" runat="server" Text='<%# Bind("phone") %>'></asp:Label>

                <br />
                 <br />
                 <b>Email:</b>

                <asp:Label ID="Label2" runat="server" Text='<%# Bind("email") %>'></asp:Label>

                <br />
                 <br />
                  
                  <b>UserName</b>

                <asp:Label ID="Label8" runat="server" Text='<%# Bind("username") %>'></asp:Label>

                <br />
                 <br />
                 
            </ItemTemplate>

        </asp:DataList>

    </div>
                                     
                                </div><!-- /.box-body -->
                               
                            </div><!-- /.box -->
                        </div>
                    </div>

                </section><!-- /.content -->
</asp:Content>

