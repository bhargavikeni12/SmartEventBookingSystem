<%@ Page Title="View Events" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewEvents.aspx.cs" Inherits="SmartEventBookingSystem.ViewEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card">
        <h2>Available Events</h2>

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="grid-style"
            BorderWidth="1"
            CellPadding="10"
            Width="100%"
            DataKeyNames="EventID"
            OnRowDeleting="GridView1_RowDeleting"
            OnRowEditing="GridView1_RowEditing"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowUpdating="GridView1_RowUpdating">

            <Columns>
                <asp:BoundField DataField="EventID" HeaderText="Event ID" ReadOnly="True" />
                <asp:BoundField DataField="EventName" HeaderText="Event Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="EventDate" HeaderText="Event Date" />
                <asp:BoundField DataField="Price" HeaderText="Price" />
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
            </Columns>

        </asp:GridView>
    </div>

</asp:Content>