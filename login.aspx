<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="Prac5.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Login</title>
</head>

<body>

<form id="form1" runat="server">

    <h1>Login</h1>

    <table>

        <tr>
            <td>Username:</td>
            <td>
                <asp:TextBox
                    ID="txtUsername"
                    runat="server">
                </asp:TextBox>
            </td>
        </tr>

        <tr>
            <td>Password:</td>
            <td>
                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password">
                </asp:TextBox>
            </td>
        </tr>

        <tr>
            <td></td>
            <td>
                <asp:CheckBox
                    ID="chkRememberMe"
                    runat="server"
                    Text="Remember Me" />
            </td>
        </tr>

        <tr>
            <td></td>
            <td>
                <asp:Button
                    ID="btnLogin"
                    runat="server"
                    Text="Login"
                    OnClick="btnLogin_Click" />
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