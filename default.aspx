<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs"
    Inherits="Prac5.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Leave Management</title>
</head>

<body>

<form id="form1" runat="server">

    <h1>Leave Management System</h1>
    <asp:Label
    ID="lblWelcome"
    runat="server"
    Font-Size="Large">
</asp:Label>

<br /><br />

    <h2>Select Leave Date</h2>


    <asp:Calendar
        ID="Calendar1"
        runat="server"
        OnSelectionChanged="Calendar1_SelectionChanged">
    </asp:Calendar>

    <br />

    <asp:Label
        ID="lblDate"
        runat="server">
    </asp:Label>

    <br /><br />

    <asp:Button
        ID="btnLeave"
        runat="server"
        Text="Apply for Leave"
        OnClick="btnLeave_Click" />

</form>

</body>
</html>