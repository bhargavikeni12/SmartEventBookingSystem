<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SmartEventBookingSystem.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card" style="text-align:center;">
        <h1>Welcome to Dashboard</h1>

        <asp:Label ID="lblWelcome" runat="server" Font-Size="Large" Font-Bold="true"></asp:Label>

        <br /><br />

        <asp:Button ID="btnManage" runat="server" Text="Manage Events" CssClass="btn-main" PostBackUrl="~/ManageEvents.aspx" />
        <asp:Button ID="btnView" runat="server" Text="View Events" CssClass="btn-main" PostBackUrl="~/ViewEvents.aspx" />
        <asp:Button ID="btnBook" runat="server" Text="Book Events" CssClass="btn-main" PostBackUrl="~/BookEvents.aspx" />
        <asp:Button ID="btnMyBookings" runat="server" Text="My Bookings" CssClass="btn-main" PostBackUrl="~/MyBookings.aspx" />
    </div>

</asp:Content>