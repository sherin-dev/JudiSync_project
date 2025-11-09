<%@ Page Title="" Language="C#" MasterPageFile="~/AssistantMasterPage2.master" AutoEventWireup="true" CodeFile="AssistantChatbot.aspx.cs" Inherits="AssistantChatbot" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <style>
     body {
         
         justify-content: center;
         align-items: center;
         height: 100vh;
         background-color: #f4f4f4;
         font-family: Arial, sans-serif;
     }
     
     .chat-container {
         width: 450px;
         background: white;
         padding: 20px;
         border-radius: 10px;
         box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
         text-align: center;
     }

     .chat-box {
         height: 300px;
         overflow-y: auto;
         border: 1px solid #ccc;
         padding: 10px;
         border-radius: 5px;
         background: #fff;
     }

     .user-message {
         text-align: right;
         background-color: #d1e7dd;
         padding: 8px;
         margin: 5px;
         border-radius: 5px;
         display: inline-block;
         max-width: 80%;
     }

     .bot-message {
         text-align: left;
         background-color: #f8d7da;
         padding: 8px;
         margin: 5px;
         border-radius: 5px;
         display: inline-block;
         max-width: 80%;
     }

     .input-container {
         display: flex;
         gap: 10px;
         margin-top: 10px;
     }

     .input-container input {
         flex-grow: 1;
         padding: 10px;
         border-radius: 5px;
         border: 1px solid #ccc;
     }

     .styled-button {
         background-color: #007bff;
         color: white;
         border: none;
         padding: 10px 20px;
         border-radius: 5px;
         cursor: pointer;
         transition: background 0.3s;
     }

     .styled-button:hover {
         background-color: #0056b3;
     }
 </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="chat-container">
     <h2>Legal Chatbot</h2>
     <div class="chat-box">
         <asp:Repeater ID="rptChat" runat="server">
             <ItemTemplate>
                 <div class="<%# Eval("Role").ToString() == "User" ? "user-message" : "bot-message" %>">
                     <%# Eval("Message") %>
                 </div>
             </ItemTemplate>
         </asp:Repeater>
     </div>
     <div class="input-container">
         <asp:TextBox ID="txtQuery" runat="server" placeholder="Enter Legal Query"></asp:TextBox>
         <asp:Button ID="btnSend" runat="server" Text="Send" CssClass="styled-button" OnClick="btnSend_Click" />
     </div>
 </div>
</asp:Content>

