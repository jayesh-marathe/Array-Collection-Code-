<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ArrayCollection.aspx.cs" Inherits="Arrays_Collections_Program.ArrayCollection" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Collections Practice</title>

<style>
body {
font-family: Arial;
background: linear-gradient(to right, #667eea, #764ba2);
}

.wrapper {
width: 85%;
margin: 30px auto;
}

.box {
background: #fff;
padding: 20px;
border-radius: 8px;
margin-bottom: 25px;
box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

input {
padding: 6px;
margin: 5px;
width: 120px;
}

.btn {
padding: 6px 15px;
border-radius: 5px;
border: none;
color: #fff;
font-weight: bold;
cursor: pointer;
}

.green { background: #4CAF50; }
.blue { background: #2196F3; }
.red { background: #f44336; }

.result {
margin-top: 10px;
font-weight: bold;
}

h2 { margin-top: 0; }
</style>
</head>

<body>
<form runat="server">
<div class="wrapper">
<div class="box">
<h2>Array (Store 5 Numbers)</h2>

<asp:TextBox ID="txtNum1" runat="server" />
<asp:TextBox ID="txtNum2" runat="server" />
<asp:TextBox ID="txtNum3" runat="server" />
<asp:TextBox ID="txtNum4" runat="server" />
<asp:TextBox ID="txtNum5" runat="server" />

<br />

<asp:Button ID="btnSaveArray" runat="server" Text="Save Numbers" CssClass="btn green" OnClick="SaveArray_Click" />

<br /><br />

Check by Index:
<asp:TextBox ID="txtArrayIndex" runat="server" />
<asp:Button ID="btnCheckArray" runat="server" Text="Check" CssClass="btn blue" OnClick="CheckArray_Click" />
<asp:Label ID="lblArrayMsg" runat="server" CssClass="result" />
</div>


<div class="box">
<h2>ArrayList (Store Multiple Values)</h2>
<asp:TextBox ID="txtList1" runat="server" />
<asp:TextBox ID="txtList2" runat="server" />
<asp:TextBox ID="txtList3" runat="server" />
<asp:TextBox ID="txtList4" runat="server" />
<asp:TextBox ID="txtList5" runat="server" />

<br />

<asp:Button ID="btnSaveList" runat="server" Text="Save List" CssClass="btn green" OnClick="SaveList_Click" />

<asp:Label ID="lblListMsg" runat="server" CssClass="result" />
</div>


<div class="box">
<h2>Dictionary (Store Key-Value Pairs)</h2>

<asp:TextBox ID="txtKey1" runat="server" placeholder="Key1" />
<asp:TextBox ID="txtVal1" runat="server" placeholder="Value1" />

<asp:TextBox ID="txtKey2" runat="server" placeholder="Key2" />
<asp:TextBox ID="txtVal2" runat="server" placeholder="Value2" />

<asp:TextBox ID="txtKey3" runat="server" placeholder="Key3" />
<asp:TextBox ID="txtVal3" runat="server" placeholder="Value3" />

<asp:TextBox ID="txtKey4" runat="server" placeholder="Key4" />
<asp:TextBox ID="txtVal4" runat="server" placeholder="Value4" />

<asp:TextBox ID="txtKey5" runat="server" placeholder="Key5" />
<asp:TextBox ID="txtVal5" runat="server" placeholder="Value5" />

<br />

<asp:Button ID="btnSaveDictionary" runat="server" Text="Save Dictionary" CssClass="btn blue" OnClick="SaveDictionary_Click" />

<br /><br />

Search by Key:
<asp:TextBox ID="txtSearchKey" runat="server" />
<asp:Button ID="btnFindKey" runat="server" Text="Find" CssClass="btn red" OnClick="FindKey_Click" />
<asp:Label ID="lblDicMsg" runat="server" CssClass="result" />
</div>

</div>
</form>
</body>
</html>
