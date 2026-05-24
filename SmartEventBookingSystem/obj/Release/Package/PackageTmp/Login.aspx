<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SmartEventBookingSystem.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card form-box">
        <h2>User Login</h2>

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-main" OnClick="btnLogin_Click" />

        <asp:Button ID="btnGoRegister" runat="server" Text="New User? Register" CssClass="btn-main" PostBackUrl="~/Register.aspx" />

        <br /><br />

        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Red"></asp:Label>
    </div>

</asp:Content>