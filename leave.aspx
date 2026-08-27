<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Leave.aspx.cs"
    Inherits="Prac5.Leave" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Leave Application</title>
</head>

<body>

<form id="form1" runat="server">

    <h1>Leave Application</h1>

    <table>

        <tr>
           
    <td>Employee Name:</td>
    <td>
        <asp:TextBox
            ID="txtEmployeeName"
            runat="server"
            ReadOnly="true">
        </asp:TextBox>
    </td>
</tr>
       

        <tr>
            <td>Leave Type:</td>
            <td>
                <asp:DropDownList
                    ID="ddlLeaveType"
                    runat="server">

                    <asp:ListItem Text="Casual Leave"
                        Value="Casual"></asp:ListItem>

                    <asp:ListItem Text="Sick Leave"
                        Value="Sick"></asp:ListItem>

                    <asp:ListItem Text="Earned Leave"
                        Value="Earned"></asp:ListItem>

                </asp:DropDownList>
            </td>
        </tr>

        <tr>
            <td>Leave Date:</td>
            <td>
                <asp:TextBox
                    ID="txtLeaveDate"
                    runat="server"
                    ReadOnly="true">
                </asp:TextBox>
            </td>
        </tr>

        <tr>
            <td>Reason:</td>
            <td>
                <asp:TextBox
                    ID="txtReason"
                    runat="server"
                    TextMode="MultiLine"
                    Rows="4">
                </asp:TextBox>
            </td>
        </tr>

        <tr>
            <td>Replacement:</td>
            <td>
                <asp:RadioButtonList
                    ID="replacement"
                    runat="server">

                    <asp:ListItem
                        Text="Ankit"
                        Value="Employee 1">
                    </asp:ListItem>

                    <asp:ListItem
                        Text="Ayush"
                        Value="Employee 2">
                    </asp:ListItem>

                    <asp:ListItem
                        Text="Kanhaiya"
                        Value="Employee 3">
                    </asp:ListItem>

                </asp:RadioButtonList>
            </td>
        </tr>

        <tr>
            <td></td>
            <td>

                <asp:Button
                    ID="btnSubmit"
                    runat="server"
                    Text="Submit Leave"
                    OnClick="btnSubmit_Click" />

                <br /><br />

                <asp:Button
                    ID="btnLogout"
                    runat="server"
                    Text="Logout"
                    OnClick="btnLogout_Click" />

            </td>
        </tr>

    </table>

    <br />

    <asp:Label
        ID="lblMessage"
        runat="server">
    </asp:Label>

</form>

</body>
</html>