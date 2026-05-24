<%@ Page Title="Manage Events" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageEvents.aspx.cs" Inherits="SmartEventBookingSystem.ManageEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card form-box">
        <h2>Add Event</h2>

        <label>Event Name</label>
        <asp:TextBox ID="txtEventName" runat="server" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <label>Description</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <label>Event Date</label>
        <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <label>Price</label>
        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control-custom"></asp:TextBox>

        <br /><br />

        <asp:Button ID="btnAddEvent" runat="server" Text="Add Event" CssClass="btn-main" OnClick="btnAddEvent_Click" />

        <asp:Button ID="btnViewEvents" runat="server" Text="View Events" CssClass="btn-main" PostBackUrl="~/ViewEvents.aspx" />

        <br /><br />

        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label>
    </div>

</asp:Content>