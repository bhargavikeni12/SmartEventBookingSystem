<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SmartEventBookingSystem.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-card form-box">
        <h2>User Registration</h2>

        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please fix the following errors:" />

        <label>Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control-custom"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="Red">*</asp:RequiredFieldValidator>

        <br /><br />

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-custom"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="Red">*</asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter valid email address" ValidationExpression="^[\w\.-]+@[\w\.-]+\.\w{2,4}$" ForeColor="Red">*</asp:RegularExpressionValidator>

        <br /><br />

        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control-custom"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" ForeColor="Red">*</asp:RequiredFieldValidator>

        <br /><br />

        <label>Confirm Password</label>
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control-custom"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm password is required" ForeColor="Red">*</asp:RequiredFieldValidator>
        <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Password and Confirm Password must match" ForeColor="Red">*</asp:CompareValidator>

        <br /><br />

        <label>Phone</label>
        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control-custom"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number is required" ForeColor="Red">*</asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number must be 10 digits" ValidationExpression="^[0-9]{10}$" ForeColor="Red">*</asp:RegularExpressionValidator>

        <br /><br />

        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-main" OnClick="btnRegister_Click" />

        <asp:Button ID="btnGoLogin" runat="server" Text="Already Registered? Login" CssClass="btn-main" PostBackUrl="~/Login.aspx" CausesValidation="false" />

        <br /><br />

        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label>
    </div>

</asp:Content>