<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestConnection.aspx.cs" Inherits="SmartEventBookingSystem.TestConnection" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">

        <div>
            <div>
    <asp:Button ID="btnTest" runat="server" Text="Test Database Connection" OnClick="btnTest_Click" />
    
    <br /><br />
    
    <asp:Label ID="lblMessage" runat="server" Font-Bold="true"></asp:Label>
</div>
        </div>
    </form>
</body>
</html>
