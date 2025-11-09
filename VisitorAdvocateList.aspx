<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VisitorAdvocateList.aspx.cs" Inherits="VisitorAdvocateList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>JudiSync </title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

<link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Nunito+Sans:200,300,400,700,900|Oswald:400,700"> 
<link rel="stylesheet" href="fonts/icomoon/style.css">

<link rel="stylesheet" href="css/bootstrap.min.css">
<link rel="stylesheet" href="css/magnific-popup.css">
<link rel="stylesheet" href="css/jquery-ui.css">
<link rel="stylesheet" href="css/owl.carousel.min.css">
<link rel="stylesheet" href="css/owl.theme.default.min.css">
<link rel="stylesheet" href="css/bootstrap-datepicker.css">
<link rel="stylesheet" href="css/mediaelementplayer.css">
<link rel="stylesheet" href="css/animate.css">
<link rel="stylesheet" href="fonts/flaticon/font/flaticon.css">
<link rel="stylesheet" href="css/fl-bigmug-line.css">


<link rel="stylesheet" href="css/aos.css">

<link rel="stylesheet" href="css/style.css">
</head>

<body>
          <div class="site-wrap">

    <div class="site-navbar mt-4">
        <div class="container py-1">
          <div class="row align-items-center">
            <div class="col-8 col-md-8 col-lg-4">
              <h1 class="mb-0"><a href="Homepage.aspx" class="text-white h2 mb-0"><strong class="text-uppercase">JudiSync<span class="text-primary"></span></strong></a></h1>
            </div>
            <div class="col-4 col-md-4 col-lg-8">
              <nav class="site-navigation text-right text-md-right" role="navigation">

                <div class="d-inline-block d-lg-none ml-md-0 mr-auto py-3"><a href="#" class="site-menu-toggle js-menu-toggle text-white"><span class="icon-menu h3"></span></a></div>

                 <ul class="site-menu js-clone-nav d-none d-lg-block">
                  <li>
                    <a href="HomePage.aspx">Home</a>
                  </li>
                  <li><a href="AboutUs.aspx">About</a></li>
                    <li><a href="Login.aspx">Login</a></li>
                    <li><a href="PetitionRegistration1.aspx">Client</a></li>
                    <li><a href="AdvocateRegistration1.aspx">Advocate</a></li>
                       <li  class="active"><a href="VisitorAdvocateList.aspx">Advocate List</a></li>
                  <li><a href="ContactUs.aspx">Contact</a></li>
                </ul>
              </nav>
            </div>
           

          </div>
        </div>
      </div>
    </div>

    <div class="site-mobile-menu">
      <div class="site-mobile-menu-header">
        <div class="site-mobile-menu-close mt-3">
          <span class="icon-close2 js-menu-toggle"></span>
        </div>
      </div>
      <div class="site-mobile-menu-body"></div>
    </div> <!-- .site-mobile-menu -->
    
    <div class="site-blocks-cover inner-page-cover overlay" style="background-image: url('images/hero_1.jpg');" min-height: 400px;" data-aos="fade" data-stellar-background-ratio="0.5">
      <div class="container">
        <div class="row align-items-center justify-content-center">
          <div class="col-md-8 text-center" data-aos="fade-up" data-aos-delay="400">
            <div style="height: 100px;"></div> 
          </div>
        </div>
      </div>
    </div>

  
        <div class="col-md-12 col-lg-7 mb-5" style="padding-left:-20px">
         <form id="form1" runat="server">

   <div style="Width:1300px;text-align:left;padding-left: 200px;">
   
       <br />
                                 
                                <div class="box-body table-responsive">
                                     <h3 class="box-title">Advocate List</h3>
                                <br />     
                                <asp:DataList ID="DataList3" runat="server"  DataKeyField="adid" >
            <HeaderTemplate>
               <table class="table table-bordered table-striped">
                  <tr>
                     <th>
                       Advocate ID
                     </th>
                     <th>
                        BAR Code
                     </th>
                     <th>
                       Name 
                     </th>
                     <th>
                       Phone 
                     </th>
                     <th>
                      Email
                     </th>
                    
                     <th>
                       Username
                     </th>
                      <th>
                        Specialization
                      </th>
                     <th>
                        Court Reg
                     </th>
                     
                      <th>
                       Photo
                     </th>
                    
                  </tr>
                 
            </HeaderTemplate>
            <ItemTemplate>
           
               <tr >
               <td>
                 <%# Eval("adid")%>
               </td>
               <td>
                <%# Eval("adcode")%>
               </td>
            
               <td>
                <%# Eval("name")%>
               </td>
               <td>
                <%# Eval("phone")%>
               </td>
               <td>
                <%# Eval("email")%>
               </td>
               
               <td>
                <%# Eval("username")%>
               </td>
                <td>
                <%# Eval("adtype")%>
                 </td>
               <td>
                <%# Eval("certificate")%>
               </td>
              
                  <td>
               <asp:Image ID="imgEmp" runat="server" Width="50px" Height="50px" ImageUrl='<%# Bind("aphoto") %>'/><br />
               </td>            
               
            </tr>
       
         </ItemTemplate>
       
</asp:DataList>

                           </div>           
                                </div>
                     
              
      

    </form>
            </div>
    

    


  <script src="js/jquery-3.3.1.min.js"></script>
  <script src="js/jquery-migrate-3.0.1.min.js"></script>
  <script src="js/jquery-ui.js"></script>
  <script src="js/popper.min.js"></script>
  <script src="js/bootstrap.min.js"></script>
  <script src="js/owl.carousel.min.js"></script>
  <script src="js/mediaelement-and-player.min.js"></script>
  <script src="js/jquery.stellar.min.js"></script>
  <script src="js/jquery.countdown.min.js"></script>
  <script src="js/jquery.magnific-popup.min.js"></script>
  <script src="js/bootstrap-datepicker.min.js"></script>
  <script src="js/aos.js"></script>
  <!-- <script src="js/circleaudioplayer.js"></script> -->

  <script src="js/main.js"></script>
    
    
</body>
</html>
