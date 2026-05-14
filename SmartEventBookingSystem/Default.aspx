<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SmartEventBookingSystem._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div style="text-align:center; padding-top:40px;">

        <h1>Smart Event & Workshop Booking System</h1>

        <p>
            Welcome to the Smart Event & Workshop Booking System developed using ASP.NET Web Forms and SQL Server.
        </p>

        <br />

        <asp:Button ID="btnRegister"
            runat="server"
            Text="Register"
            PostBackUrl="~/Register.aspx"
            Width="200"
            Height="40" />

        <br /><br />

        <asp:Button ID="btnLogin"
            runat="server"
            Text="Login"
            PostBackUrl="~/Login.aspx"
            Width="200"
            Height="40" />

        <br /><br />

        <asp:Button ID="btnViewEvents"
            runat="server"
            Text="View Events"
            PostBackUrl="~/ViewEvents.aspx"
            Width="200"
            Height="40" />

    </div>

</asp:Content>