<%@ Page Title="Book Events" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BookEvents.aspx.cs" Inherits="SmartEventBookingSystem.BookEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card">
        <h2>Book Available Events</h2>

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid-style"
            Width="100%"
            CellPadding="10"
            BorderWidth="1"
            DataKeyNames="EventID"
            OnRowCommand="GridView1_RowCommand">

            <Columns>
                <asp:BoundField DataField="EventID" HeaderText="Event ID" />
                <asp:BoundField DataField="EventName" HeaderText="Event Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="EventDate" HeaderText="Event Date" />
                <asp:BoundField DataField="Price" HeaderText="Price" />
                <asp:ButtonField Text="Book" CommandName="BookEvent" ButtonType="Button" />
            </Columns>

        </asp:GridView>

        <br />

        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label>
    </div>

</asp:Content>