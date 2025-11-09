<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>JudiSync</title>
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
             <h1 class="mb-0"><a href="Homepage.aspx" class="text-white h2 mb-0"><strong class="text-uppercase">JudiSync <span class="text-primary"></span></strong></a></h1>
           </div>
           <div class="col-4 col-md-4 col-lg-8">
             <nav class="site-navigation text-right text-md-right" role="navigation">

               <div class="d-inline-block d-lg-none ml-md-0 mr-auto py-3"><a href="#" class="site-menu-toggle js-menu-toggle text-white"><span class="icon-menu h3"></span></a></div>

                <ul class="site-menu js-clone-nav d-none d-lg-block">
  <li >
    <a href="HomePage.aspx">Home</a>
  </li>
  <li ><a href="AboutUs.aspx">About</a></li>
    <li class="active"><a href="Login.aspx">Login</a></li>
    <li><a href="PetitionRegistration1.aspx">Client</a></li>
    <li><a href="AdvocateRegistration1.aspx">Advocate</a></li>
       <li><a href="VisitorAdvocateList.aspx">Advocate List</a></li>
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
   
   <div class="site-blocks-cover overlay" style="background-image: url('images/court2.jpg'); height: 70vh;" data-aos="fade" data-stellar-background-ratio="0.5">
     <div class="container">
       <div class="row align-items-center justify-content-center">
         <div class="col-md-8 text-center" data-aos="fade-up" data-aos-delay="400">
           <h1 class="mb-4">  </h1>
          <%-- <p class="mb-5">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Praesentium facere officiis in quo, corporis quasi.</p>
           <p><a href="#" class="btn btn-primary px-4 py-3">Get Started</a></p>--%>
         </div>
       </div>
     </div>
   </div>
   
   
   

   <div class="site-section section-5">
     <div class="container">
       <div class="row">
         <div class="col-lg-5 mr-auto">
           <h2 class="mb-4">The proceedings of the Supreme Court are conducted in English only.<span class="text-primary">Quality Service</span></h2>
           <p> Supreme Court Rules, 1966 are framed under Article 145 of the Constitution to regulate the practice and procedure of the Supreme Court.</p>
           <!-- <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Aliquid modi porro impedit ea saepe nihil distinctio labore expedita, debitis numquam!</p> -->

           <div class="call-now">
             <span>Call Now For Immediate Assistance</span>
           </div>
         </div>
         <div class="col-lg-6">
           <div class="form-request">
            
             <form id="form2" runat="server">
                <asp:Label ID="Label1" runat="server" Text="Username:" Font-Bold="True" 
           Font-Names="Arial" Font-Size="Medium" ForeColor="#cea15a"></asp:Label>
            <br />
       <asp:TextBox ID="TextBox1" runat="server" Height="35px" Width="325px" ></asp:TextBox>
            <br />
         <asp:Label ID="Label2" runat="server" Text="Password:" Font-Bold="True" 
           Font-Names="Arial" Font-Size="Medium" ForeColor="#cea15a"></asp:Label>
            <br />
      <asp:TextBox ID="TextBox2" runat="server" Width="325px" Height="35px" 
                                TextMode="Password" ></asp:TextBox>
                                <br />
 <br />
    &nbsp;<asp:Button 
                ID="Button1" runat="server" Height="35px" Text="Login"  
                style="background-color:#cea15a;border:1px Solid gray;color:white;" onclick="Button1_Click"  
       Width="170px"/> &nbsp;&nbsp;<asp:Button ID="Button2" 
                runat="server" Height="35px"  Text="Cancel"  style="background-color:#cea15a;border:1px Solid gray;color:white;"  
       Width="140px" onclick="Button2_Click"/>
        <br />
        <asp:Label ID="Label4" runat="server" Text=""></asp:Label>
               </form>
           </div>
         </div>
       </div>
     </div>
   </div>
   




   

   <div class="bg-primary" data-aos="fade">
     <div class="container">
       <div class="row">
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-facebook text-white"></span></a>
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-twitter text-white"></span></a>
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-instagram text-white"></span></a>
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-linkedin text-white"></span></a>
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-pinterest text-white"></span></a>
         <a href="#" class="col-2 text-center py-4 social-icon d-block"><span class="icon-youtube text-white"></span></a>
       </div>
     </div>
   </div>
   <div class="row pt-5 mt-5 text-center">
   <div class="col-md-12">
           <p>
           Copyright &copy;<script>                                document.write(new Date().getFullYear());</script> All rights reserved | This template is made with <i class="icon-heart text-danger" aria-hidden="true"></i> 
           <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
           </p>
         </div>
          </div>
  <%-- <footer class="site-footer">
     <div class="container">
       <div class="row pt-5 mt-5 text-center">
         <div class="col-md-12">
           <p>
           Copyright &copy;<script>                                document.write(new Date().getFullYear());</script> All rights reserved | This template is made with <i class="icon-heart text-danger" aria-hidden="true"></i> by 
           <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
           </p>
         </div>
         
       </div>
     </div>
   </footer>--%>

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
   
   <%--<form id="form1" runat="server">
   </form>--%>
</body>
</html>
