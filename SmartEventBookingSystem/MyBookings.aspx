<%@ Page Title="My Bookings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="SmartEventBookingSystem.MyBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card">
        <h2>My Booked Events</h2>

        <asp:Label ID="lblUser" runat="server" Font-Bold="true"></asp:Label>

        <br /><br />

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid-style"
            Width="100%"
            CellPadding="10"
            BorderWidth="1">

            <Columns>
                <asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
                <asp:BoundField DataField="EventName" HeaderText="Event Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="EventDate" HeaderText="Event Date" />
                <asp:BoundField DataField="Price" HeaderText="Price" />
                <asp:BoundField DataField="BookingDate" HeaderText="Booking Date" />
            </Columns>

        </asp:GridView>
    </div>

</asp:Content>